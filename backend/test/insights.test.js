// Card insights (docs/next-steps-plan.md, Phase 3): what the server accepts
// and how it counts. A fake Firestore records the writes.
const test = require('node:test');
const assert = require('node:assert/strict');
const { cleanItems, recordInsights, EVENTS, weekKey, weeksToDelete } = require('../src/services/insights');

function fakeDb() {
  const writes = [];
  const ref = (path) => ({
    path,
    collection: (c) => ({ doc: (d) => ref(`${path}/${c}/${d}`) }),
  });
  return {
    writes,
    collection: (c) => ({ doc: (d) => ref(`${c}/${d}`) }),
    batch: () => ({
      set: (r, data, opts) => writes.push({ path: r.path, data, opts }),
      commit: async () => {},
    }),
  };
}

// FieldValue.increment(n) as a plain number, for comparing.
const plain = (v) => (v && typeof v === 'object' && 'operand' in v ? v.operand : v && typeof v === 'object' ? Object.fromEntries(Object.entries(v).map(([k, x]) => [k, plain(x)])) : v);

test('only real lessons, cards and events are kept; counts are capped', () => {
  const items = cleanItems({
    items: [
      { topicId: 'ch1-t1', card: 3, event: 'wrong', n: 2 },
      { topicId: 'ch1-t1', card: 99, event: 'wrong' }, // no such card
      { topicId: 'ch9-t9', card: 0, event: 'opened' }, // no such lesson
      { topicId: 'ch1-t1', card: 0, event: 'mouse-moved' }, // no such event
      { topicId: 'ch1-t1', card: 0, event: 'opened', n: 5000 },
      'junk',
    ],
  });
  assert.deepEqual(items, [
    { topicId: 'ch1-t1', card: 3, event: 'wrong', n: 2 },
    { topicId: 'ch1-t1', card: 0, event: 'opened', n: 50 },
  ]);
});

test('a batch that isn\'t one is refused', () => {
  assert.equal(cleanItems({}), null);
  assert.equal(cleanItems({ items: [] }), null);
  assert.equal(cleanItems({ items: new Array(201).fill({ topicId: 'ch1-t1', card: 0, event: 'opened' }) }), null);
});

test('counts go to one doc per card and week, with no user, day or language in them', async () => {
  const db = fakeDb();
  await recordInsights(db, [
    { topicId: 'ch1-t1', card: 3, event: 'opened', n: 1 },
    { topicId: 'ch1-t1', card: 3, event: 'wrong', n: 1 },
    { topicId: 'ch1-t1', card: 3, event: 'opened', n: 2 },
    { topicId: 'ch1-t2', card: 0, event: 'skipped', n: 1 },
  ], new Date(2026, 10, 28));
  assert.deepEqual(db.writes.map((w) => w.path), ['insights/2026-W48/cards/ch1-t1_3', 'insights/2026-W48/cards/ch1-t2_0']);
  assert.deepEqual(plain(db.writes[0].data), { topicId: 'ch1-t1', card: 3, e: { opened: 3, wrong: 1 } });
  assert.deepEqual(plain(db.writes[1].data), { topicId: 'ch1-t2', card: 0, e: { skipped: 1 } });
  assert.deepEqual(db.writes[0].opts, { merge: true });
  assert.ok(!JSON.stringify(db.writes).match(/uid|user|email|lang|2026-11-28/i));
});

test('ISO weeks, including the turn of the year', () => {
  assert.equal(weekKey(new Date(2026, 10, 28)), '2026-W48');
  assert.equal(weekKey(new Date(2026, 0, 1)), '2026-W01'); // a Thursday
  assert.equal(weekKey(new Date(2027, 0, 1)), '2026-W53'); // a Friday: still 2026's last week
  assert.equal(weekKey(new Date(2024, 11, 30)), '2025-W01'); // a Monday in 2025's first week
});

test('weeks older than 12 months are the ones to delete', () => {
  const today = new Date(2026, 10, 28);
  assert.deepEqual(weeksToDelete(['2025-W47', '2025-W48', '2025-W49', '2026-W48', 'junk'], today), ['2025-W47']);
});

test('every event the app sends is one the server knows', () => {
  assert.deepEqual(EVENTS, ['opened', 'right', 'wrong', 'skipped', 'explain', 'ask', 'hint', 't10', 't30', 't120', 'tlong']);
});

const { rankCards, formatReport } = require('../src/services/insightsReport');

test('the report sums days per card and ranks confusing cards first', () => {
  const docs = [
    { topicId: 'ch1-t1', card: 3, e: { opened: 10, right: 2, wrong: 4 } },
    { topicId: 'ch1-t1', card: 3, e: { opened: 5, right: 1, wrong: 3, explain: 2 } },
    { topicId: 'ch1-t2', card: 0, e: { opened: 20, right: 18, wrong: 2, skipped: 1 } },
    { topicId: 'ch1-t3', card: 1, e: { opened: 2, wrong: 2 } }, // too few to judge
    { topicId: 'ch1-t4', card: 2, e: { opened: 8, right: 1, wrong: 7 } }, // high, but too few opens to show
  ];
  const ranked = rankCards(docs);
  assert.deepEqual(ranked.map((c) => `${c.topicId}#${c.card}`), ['ch1-t1#3', 'ch1-t2#0']);
  assert.equal(ranked[0].opened, 15);
  assert.equal(ranked[0].wrong, 0.7);
  const text = formatReport(ranked, (t, c) => `title ${t} ${c}`, { weeks: 4 });
  assert.match(text, /fewer than 10 times are left out/);
  assert.match(text, /ch1-t1 #4 +15 +70%/);
  assert.match(text, /title ch1-t1 3/);
});
