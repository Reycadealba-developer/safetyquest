import assert from "node:assert/strict";
import test from "node:test";
import { isLessonOpen, isPastDue } from "../../shared/schedule.ts";

const at = (time: string) => Date.parse(`${time}+08:00`);

// The server runs in UTC and a teacher's browser in Philippine time. Both must agree.
for (const zone of ["UTC", "Asia/Manila", "America/New_York"]) {
  test(`a lesson runs on Philippine days when the clock is set to ${zone}`, () => {
    const before = process.env.TZ;
    process.env.TZ = zone;
    try {
      for (const [opens, due] of [["Dec 30, 2026", "Jan 13, 2027"], ["2026-12-30", "2027-01-13"]]) {
        assert.equal(isLessonOpen(opens, due, at("2026-12-29T23:59:59")), false);
        assert.equal(isLessonOpen(opens, due, at("2026-12-30T00:00:00")), true);
        assert.equal(isLessonOpen(opens, due, at("2027-01-13T23:59:59")), true);
        assert.equal(isLessonOpen(opens, due, at("2027-01-14T00:00:00")), false);
      }
      assert.equal(isLessonOpen("2026-12-29T17:00:00.000Z", "", at("2026-12-30T00:00:00")), true);
      assert.equal(isLessonOpen("2026-12-29T17:00:00.000Z", "", at("2026-12-29T23:59:59")), false);
    } finally {
      if (before === undefined) delete process.env.TZ; else process.env.TZ = before;
    }
  });
}

test("the due day itself is not past due, and empty dates set no limit", () => {
  assert.equal(isPastDue("Jan 13, 2027", at("2027-01-13T12:00:00")), false);
  assert.equal(isPastDue("Jan 13, 2027", at("2027-01-14T00:00:00")), true);
  assert.equal(isPastDue("", 0), false);
  assert.equal(isLessonOpen("", "", 0), true);
  assert.equal(isLessonOpen(undefined, "not a date", 0), true);
});
