const test = require('node:test');
const assert = require('node:assert/strict');
const { buildLeaders } = require('../src/services/leaderboard');

const docs = [
  { id: 'a', data: { name: 'Ayşe', surname: 'Y', totalScore: 90 } },
  { id: 'b', data: { name: 'Bora', totalScore: 80, preferences: { hideMeFromLeaderboard: true } } },
  { id: 'c', data: { email: 'cem@example.com', totalScore: 70 } },
  { id: 'd', data: { name: 'Deniz', totalScore: 60, preferences: { hideMeFromLeaderboard: false } } },
];

test('hidden learners are left out and ranks close up', () => {
  const rows = buildLeaders(docs, 10);
  assert.deepEqual(rows.map((r) => [r.uid, r.rank]), [['a', 1], ['c', 2], ['d', 3]]);
});

test('limit applies after filtering; names fall back to the email prefix', () => {
  const rows = buildLeaders(docs, 2);
  assert.equal(rows.length, 2);
  assert.equal(rows[1].name, 'cem');
});
