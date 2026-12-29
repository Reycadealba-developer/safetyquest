"""Carry the last few live releases into the new build.

Every Pages deploy replaces the whole site. A student who still has the app open
keeps asking for files from the release they started with, so that release has to
stay online or their pictures go missing.

Run after package_web.py, with PAGES_URL set to the live site's address.
"""

from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path, PurePosixPath
import re
import shutil
import sys
import time
from urllib.error import HTTPError
from urllib.parse import quote
from urllib.request import Request, urlopen

# A release is about 150 MB and a Pages site may hold 1 GB.
KEEP = 3
INDEX = "releases.json"
FILES = "files.json"


def fetch(url, attempts=3):
    """The file's bytes, or None when the site does not have it."""
    for attempt in range(attempts):
        try:
            with urlopen(Request(url, headers={"Cache-Control": "no-cache"}), timeout=60) as response:
                return response.read()
        except HTTPError as error:
            if error.code == 404:
                return None
            if attempt == attempts - 1:
                raise
        except OSError:
            if attempt == attempts - 1:
                raise
        time.sleep(2 * (attempt + 1))


def valid_revision(value):
    return isinstance(value, str) and re.fullmatch(r"[a-f0-9]{7,40}", value) is not None


def safe_path(value):
    if not isinstance(value, str) or not value or "\\" in value or ":" in value:
        return False
    path = PurePosixPath(value)
    return not path.is_absolute() and ".." not in path.parts


def live_releases(site, stamp):
    """Releases on the live site, newest first."""
    listing = fetch(f"{site}/{INDEX}?v={stamp}")
    if listing is not None:
        return [item for item in json.loads(listing) if valid_revision(item)]
    # A site published before this script existed names its one release in the page.
    page = fetch(f"{site}/index.html?v={stamp}") or b""
    match = re.search(rb'const releaseBase = "releases/([a-f0-9]{7,40})/"', page)
    return [match.group(1).decode()] if match else []


def copy_release(site, root, revision, fallback):
    """Download one release. Returns how many files were saved."""
    base = f"{site}/releases/{revision}"
    target = root / "releases" / revision
    listing = fetch(f"{base}/{FILES}")
    names = [name for name in json.loads(listing) if safe_path(name)] if listing is not None else fallback

    def save(name):
        content = fetch(f"{base}/{quote(name)}")
        if content is None:
            return None
        path = target / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(content)
        return name

    try:
        with ThreadPoolExecutor(max_workers=8) as pool:
            saved = sorted(name for name in pool.map(save, names) if name)
    except Exception:
        shutil.rmtree(target, ignore_errors=True)
        raise
    if saved:
        (target / FILES).write_text(json.dumps(saved), encoding="utf-8")
    return len(saved)


def main(root=Path("build/web")):
    revision = os.environ["GITHUB_SHA"]
    site = os.environ["PAGES_URL"].rstrip("/")
    release = root / "releases" / revision
    names = sorted(path.relative_to(release).as_posix() for path in release.rglob("*") if path.is_file() and path.name != FILES)
    if not names:
        raise RuntimeError(f"No packaged release in {release}. Run package_web.py first.")
    (release / FILES).write_text(json.dumps(names), encoding="utf-8")

    kept = [revision]
    # An older release is a courtesy to open apps, so a failed copy never blocks the new one.
    try:
        previous = [item for item in live_releases(site, revision) if item != revision][:KEEP]
    except Exception as error:
        print(f"::warning::Could not read the live releases: {error}")
        previous = []
    for item in previous:
        try:
            count = copy_release(site, root, item, names)
        except Exception as error:
            print(f"::warning::Could not keep release {item}: {error}")
            continue
        if count:
            kept.append(item)
            print(f"Kept release {item} ({count} files)")
        else:
            print(f"::warning::Release {item} has no files left to keep")
    (root / INDEX).write_text(json.dumps(kept), encoding="utf-8")
    print(f"Releases on the new site: {len(kept)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
