/* When a lesson opens and closes. Teachers pick calendar days, and a day means a
   Philippine day wherever this runs: the server's clock is UTC, eight hours behind.
   The Philippines has no daylight saving, so the offset never changes. */

const MANILA = 8 * 3600_000;
const DAY = 86400_000;

/** The first moment of a saved date in the Philippines. Dates may be ISO
    (`2026-03-26`) or display form (`Mar 26, 2026`); empty or unreadable gives null. */
function dayStart(value: string | undefined): number | null {
  const text = value?.trim();
  if (!text) return null;
  const iso = /^(\d{4})-(\d{2})-(\d{2})$/.exec(text);
  if (iso) return Date.UTC(Number(iso[1]), Number(iso[2]) - 1, Number(iso[3])) - MANILA;
  const parsed = new Date(text);
  if (Number.isNaN(parsed.getTime())) return null;
  // A full timestamp is a real moment, so find which Philippine day it falls on.
  if (/^\d{4}-\d{2}-\d{2}T/.test(text)) return Math.floor((parsed.getTime() + MANILA) / DAY) * DAY - MANILA;
  // Display dates are read in the local zone, so the local parts are the day as written.
  return Date.UTC(parsed.getFullYear(), parsed.getMonth(), parsed.getDate()) - MANILA;
}

/** True once the due day has ended. The due day itself still counts. */
export function isPastDue(due: string | undefined, now = Date.now()) {
  const start = dayStart(due);
  return start !== null && now >= start + DAY;
}

/** True from the start of the opening day to the end of the due day. Empty dates set no limit. */
export function isLessonOpen(opens: string | undefined, due: string | undefined, now = Date.now()) {
  const start = dayStart(opens);
  return (start === null || now >= start) && !isPastDue(due, now);
}
