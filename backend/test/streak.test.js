const test = require('node:test');
const assert = require('node:assert/strict');
const { computeStreak } = require('../src/services/streak');

// 2026-11-26 is a Thursday (weekday index 3).
const thu = new Date(2026, 10, 26, 10, 0);
const day = (offset) => new Date(2026, 10, 26 + offset, 9, 0);

test('first login starts a streak of 1', () => {
  const r = computeStreak({ now: thu });
  assert.equal(r.streak, 1);
  assert.deepEqual(r.weekActiveDays, [3]);
});

test('consecutive days grow the streak; same day keeps it', () => {
  assert.equal(computeStreak({ now: thu, streak: 4, lastLogin: day(-1) }).streak, 5);
  assert.equal(computeStreak({ now: thu, streak: 4, lastLogin: day(0) }).streak, 4);
});

test('a missed day resets the streak when rest days are off', () => {
  const r = computeStreak({ now: thu, streak: 4, lastLogin: day(-2) });
  assert.equal(r.streak, 1);
  assert.equal(r.restDayUsedNow, false);
});

test('rest day: one missed day keeps the streak and is shown, not counted', () => {
  // Active Mon, Tue; rested Wed; back Thu.
  const r = computeStreak({ now: thu, streak: 2, lastLogin: day(-2), restDaysEnabled: true });
  assert.equal(r.streak, 3);
  assert.equal(r.restDayUsedNow, true);
  assert.equal(r.restDayIndex, 2); // Wednesday
  assert.deepEqual(r.weekActiveDays, [0, 1, 3]); // Mon, Tue, Thu — not Wed
});

test('only one rest day per week', () => {
  const usedMonday = day(-3); // already rested on Monday this week
  const r = computeStreak({
    now: thu, streak: 1, lastLogin: day(-2), restDaysEnabled: true, lastRestDay: usedMonday,
  });
  assert.equal(r.streak, 1);
  assert.equal(r.restDayUsedNow, false);
});

test('a rest day from last week does not block this week', () => {
  const lastWeek = day(-8);
  const r = computeStreak({
    now: thu, streak: 5, lastLogin: day(-2), restDaysEnabled: true, lastRestDay: lastWeek,
  });
  assert.equal(r.streak, 6);
});

test('two missed days still reset, even with rest days on', () => {
  const r = computeStreak({ now: thu, streak: 5, lastLogin: day(-3), restDaysEnabled: true });
  assert.equal(r.streak, 1);
});

test('stored days of this week are kept; last week is dropped', () => {
  const monday = new Date(2026, 10, 23);
  const keep = computeStreak({ now: thu, streak: 1, lastLogin: day(-2), weekStart: monday, weekActiveDays: [0, 1] });
  assert.deepEqual(keep.weekActiveDays, [0, 1, 3]);
  const lastMonday = new Date(2026, 10, 16);
  const drop = computeStreak({ now: thu, streak: 1, lastLogin: day(-2), weekStart: lastMonday, weekActiveDays: [5, 6] });
  assert.deepEqual(drop.weekActiveDays, [3]);
});
