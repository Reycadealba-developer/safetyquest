"""Run with: python3 -m unittest discover -s tool -p "*_test.py" """

import functools
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
import json
import os
from pathlib import Path
import sys
import tempfile
import threading
import unittest

sys.path.insert(0, str(Path(__file__).parent))
import keep_releases


class Quiet(SimpleHTTPRequestHandler):
    def log_message(self, *args):
        pass


def package(root, revision, files):
    release = root / "releases" / revision
    for name, content in files.items():
        path = release / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content)
    (root / "index.html").write_text(f'const releaseBase = "releases/{revision}/";')


class KeepReleases(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)

    def deploy(self, live, revision, files):
        """Build a new site next to the live one and return its folder."""
        root = self.folder / f"site-{revision}"
        package(root, revision, files)
        server = ThreadingHTTPServer(("127.0.0.1", 0), functools.partial(Quiet, directory=str(live)))
        threading.Thread(target=server.serve_forever, daemon=True).start()
        try:
            os.environ.update(GITHUB_SHA=revision, PAGES_URL=f"http://127.0.0.1:{server.server_port}/")
            keep_releases.main(root)
        finally:
            server.shutdown()
            server.server_close()
        return root

    def listed(self, root):
        return json.loads((root / "releases.json").read_text())

    def test_first_run_keeps_a_release_published_without_a_file_list(self):
        live = self.folder / "live"
        package(live, "aaaaaaa", {"main.dart.js": "old", "assets/a b.png": "old picture"})
        root = self.deploy(live, "bbbbbbb", {"main.dart.js": "new", "assets/a b.png": "new picture", "assets/new.png": "x"})
        self.assertEqual(self.listed(root), ["bbbbbbb", "aaaaaaa"])
        self.assertEqual((root / "releases/aaaaaaa/assets/a b.png").read_text(), "old picture")
        self.assertEqual((root / "releases/bbbbbbb/assets/a b.png").read_text(), "new picture")

    def test_keeps_files_the_new_release_removed_and_drops_the_oldest(self):
        live = self.folder / "live"
        package(live, "1111111", {"assets/only-here.png": "1"})
        for number in "23456":
            live = self.deploy(live, number * 7, {"assets/x.png": number})
        self.assertEqual(self.listed(live), ["6666666", "5555555", "4444444", "3333333"])
        self.assertFalse((live / "releases/2222222").exists())

        root = self.deploy(live, "7777777", {"assets/y.png": "7"})
        self.assertEqual((root / "releases/6666666/assets/x.png").read_text(), "6")

    def test_publishing_the_same_commit_again_keeps_the_older_releases(self):
        live = self.folder / "live"
        package(live, "aaaaaaa", {"main.dart.js": "a"})
        live = self.deploy(live, "bbbbbbb", {"main.dart.js": "b"})
        live = live.rename(self.folder / "published")
        self.assertEqual(self.listed(self.deploy(live, "bbbbbbb", {"main.dart.js": "b"})), ["bbbbbbb", "aaaaaaa"])

    def test_an_empty_or_unreachable_site_does_not_block_the_deploy(self):
        empty = self.folder / "empty"
        empty.mkdir()
        self.assertEqual(self.listed(self.deploy(empty, "ccccccc", {"main.dart.js": "c"})), ["ccccccc"])

    def test_refuses_paths_outside_the_release(self):
        for name in ("../x", "/etc/x", "a/../../x", "C:/x", "a\\b", "", None):
            self.assertFalse(keep_releases.safe_path(name), name)
        self.assertTrue(keep_releases.safe_path("assets/a b.png"))


if __name__ == "__main__":
    unittest.main()
