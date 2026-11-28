// ─────────────────────────────────────────────────────────────────────────────
// Daily streak + this week's active days (dashboard "P S Ç P C C P" row).
//
// Rest days (accessibility Phase 6, "Dinlenme günü"): when the learner has
// turned them on, missing exactly one day doesn't break the streak — once per
// calendar week (Mon–Sun, by the week of the missed day). The rest day itself
// isn't counted as active; the week row shows it separately.
// ─────────────────────────────────────────────────────────────────────────────

const DAY_MS = 24 * 60 * 60 * 1000;

function startOfDay(d) {
  return new Date(d.getFullYear(), d.getMonth(), d.getDate());
}

/** 0 = Monday … 6 = Sunday. */
function weekdayIndex(day) {
  const js = day.getDay(); // 0 = Sunday
  return js === 0 ? 6 : js - 1;
}

function mondayOf(day) {
  const d = startOfDay(day);
  d.setDate(d.getDate() - weekdayIndex(d));
  return d;
}

function daysBetween(a, b) {
  return Math.round((startOfDay(b) - startOfDay(a)) / DAY_MS);
}

function sameDay(a, b) {
  return !!a && !!b && daysBetween(a, b) === 0;
}

/**
 * @param {object} p
 * @param {Date} p.now
 * @param {number} p.streak            stored streak (0 if none)
 * @param {Date|null} p.lastLogin       stored last login
 * @param {boolean} p.restDaysEnabled  the learner's "Dinlenme günü" setting
 * @param {Date|null} p.lastRestDay     last rest day used, if any
 * @param {Date|null} p.weekStart       Monday the stored weekActiveDays belong to
 * @param {number[]} p.weekActiveDays   stored active weekday indices
 * @returns {{streak:number, weekStart:Date, weekActiveDays:number[],
 *            lastRestDay:Date|null, restDayUsedNow:boolean, restDayIndex:number|null}}
 */
function computeStreak({ now, streak = 0, lastLogin = null, restDaysEnabled = false,
  lastRestDay = null, weekStart = null, weekActiveDays = [] }) {
  const today = startOfDay(now);
  let nextStreak;
  let restDay = lastRestDay ? startOfDay(lastRestDay) : null;
  let restDayUsedNow = false;

  if (!lastLogin) {
    nextStreak = 1;
  } else {
    const gap = daysBetween(lastLogin, today);
    if (gap <= 0) {
      nextStreak = Math.max(streak, 1);
    } else if (gap === 1) {
      nextStreak = streak + 1;
    } else if (gap === 2 && restDaysEnabled && streak > 0) {
      const missed = new Date(today);
      missed.setDate(missed.getDate() - 1);
      const restAvailable = !restDay || mondayOf(restDay).getTime() !== mondayOf(missed).getTime();
      if (restAvailable) {
        nextStreak = streak + 1; // today continues the streak; the rest day isn't counted
        restDay = missed;
        restDayUsedNow = true;
      } else {
        nextStreak = 1;
      }
    } else {
      nextStreak = 1;
    }
  }

  // ── This week's active days ──
  // 1) Walk back from today marking the streak's days in this week, skipping
  //    the rest day (it doesn't count and isn't "active").
  // 2) Merge the stored days if they belong to this week (keeps days that
  //    aren't part of the current streak). A new Monday starts fresh.
  const monday = mondayOf(today);
  const active = new Set();
  let remaining = nextStreak;
  for (const d = new Date(today); remaining > 0 && d >= monday; d.setDate(d.getDate() - 1)) {
    if (sameDay(d, restDay)) continue;
    active.add(weekdayIndex(d));
    remaining--;
  }
  if (weekStart && startOfDay(weekStart).getTime() === monday.getTime() && Array.isArray(weekActiveDays)) {
    for (const i of weekActiveDays) {
      if (Number.isInteger(i) && i >= 0 && i <= 6) active.add(i);
    }
  }

  const restDayIndex = restDay && mondayOf(restDay).getTime() === monday.getTime() ? weekdayIndex(restDay) : null;
  if (restDayIndex !== null) active.delete(restDayIndex);

  return {
    streak: nextStreak,
    weekStart: monday,
    weekActiveDays: [...active].sort((a, b) => a - b),
    lastRestDay: restDay,
    restDayUsedNow,
    restDayIndex,
  };
}

module.exports = { computeStreak, mondayOf, weekdayIndex };
