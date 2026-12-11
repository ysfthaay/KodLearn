// Card insights (docs/next-steps-plan.md, Phase 3): anonymous counts per
// lesson card and week, to find the cards that confuse people. Only
// learners who said yes send them. Nothing about who sent them is stored:
// no user id, no day or time, no language, only the lesson, card, event and
// week. Weeks and no language split keep groups large, so a count can't be
// matched to one learner (docs/kvkk-review.md, finding 1).
//
//   insights/{YYYY-Www}/cards/{topicId_card}
//     { topicId, card, e: { opened: 12, wrong: 3, … } }

const { FieldValue } = require('firebase-admin/firestore');
const { cardCount } = require('../data/lessons');

// opened · first answer right / wrong · left without trying its exercises ·
// "explain differently" · "ask about this example" · a hint · time on the card
const EVENTS = ['opened', 'right', 'wrong', 'skipped', 'explain', 'ask', 'hint', 't10', 't30', 't120', 'tlong'];
const MAX_ITEMS = 200;
const MAX_COUNT = 50;

/**
 * The batch as clean items, or null when it isn't one. Unknown lessons,
 * cards and events are dropped; counts are capped, so one client can't
 * flood a card.
 */
function cleanItems(body) {
  const items = body && body.items;
  if (!Array.isArray(items) || items.length === 0 || items.length > MAX_ITEMS) return null;
  const out = [];
  for (const it of items) {
    if (!it || typeof it !== 'object') continue;
    const { topicId, card, event, n } = it;
    if (!Number.isInteger(card) || card < 0 || card >= cardCount(topicId)) continue;
    if (!EVENTS.includes(event)) continue;
    const count = Number.isInteger(n) ? Math.min(Math.max(n, 1), MAX_COUNT) : 1;
    out.push({ topicId, card, event, n: count });
  }
  return out;
}

/** The ISO week of a date, e.g. 2026-11-28 → "2026-W48". */
function weekKey(d) {
  const t = new Date(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()));
  const day = t.getUTCDay() || 7; // Monday 1 … Sunday 7
  t.setUTCDate(t.getUTCDate() + 4 - day); // the week's Thursday decides its year
  const year = t.getUTCFullYear();
  const week = Math.ceil(((t - Date.UTC(year, 0, 1)) / 86400000 + 1) / 7);
  return `${year}-W${String(week).padStart(2, '0')}`;
}

/** Adds the counts to the week's card docs, one write per card. */
async function recordInsights(db, items, today = new Date()) {
  const byCard = new Map();
  for (const it of items) {
    const key = `${it.topicId}_${it.card}`;
    if (!byCard.has(key)) byCard.set(key, { topicId: it.topicId, card: it.card, e: {} });
    const c = byCard.get(key);
    c.e[it.event] = (c.e[it.event] || 0) + it.n;
  }
  const week = db.collection('insights').doc(weekKey(today)).collection('cards');
  const batch = db.batch();
  for (const [key, c] of byCard) {
    const e = Object.fromEntries(Object.entries(c.e).map(([k, v]) => [k, FieldValue.increment(v)]));
    batch.set(week.doc(key), { topicId: c.topicId, card: c.card, e }, { merge: true });
  }
  await batch.commit();
  return byCard.size;
}

// Kept 12 months, then deleted (docs/kvkk-review.md, finding 6; the
// information notice says so).
const KEEP_WEEKS = 52;

/** Week ids (YYYY-Www) older than [KEEP_WEEKS] before [today]. */
function weeksToDelete(weekIds, today = new Date(), keep = KEEP_WEEKS) {
  const cutoff = new Date(today);
  cutoff.setDate(cutoff.getDate() - 7 * keep);
  const oldest = weekKey(cutoff);
  return weekIds.filter((id) => /^\d{4}-W\d{2}$/.test(id) && id < oldest);
}

module.exports = { EVENTS, cleanItems, recordInsights, weekKey, weeksToDelete, KEEP_WEEKS };
