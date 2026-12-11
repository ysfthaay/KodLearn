// The card insights report (docs/next-steps-plan.md, Phase 3): sums the
// daily counts and ranks the cards that seem to confuse people. Pure, so
// it's tested; scripts/insights.js reads Firestore and prints it.

const MIN_ANSWERS = 5; // a wrong-answer rate needs a few answers to mean much
const MIN_OPENS = 5;
// Cards opened fewer times than this in the period aren't shown at all:
// small numbers could point at one learner (docs/kvkk-review.md).
const MIN_SHOWN = 10;

/** Adds up daily card docs ({topicId, card, e: {…}}) per card. */
function sumCards(docs) {
  const cards = new Map();
  for (const d of docs) {
    if (!d || typeof d.topicId !== 'string' || !Number.isInteger(d.card)) continue;
    const key = `${d.topicId}#${d.card}`;
    const c = cards.get(key) || { topicId: d.topicId, card: d.card, e: {} };
    for (const [k, v] of Object.entries(d.e || {})) if (typeof v === 'number') c.e[k] = (c.e[k] || 0) + v;
    cards.set(key, c);
  }
  return [...cards.values()];
}

const rate = (part, whole, min) => (whole >= min ? part / whole : null);

/**
 * Each card with its rates and a score; the highest scores need a look
 * first. Wrong first answers weigh most, then skips, then "explain it
 * differently", then hints.
 */
function rankCards(docs) {
  return sumCards(docs)
    .map((c) => {
      const e = c.e;
      const answers = (e.right || 0) + (e.wrong || 0);
      const opened = e.opened || 0;
      const wrong = rate(e.wrong || 0, answers, MIN_ANSWERS);
      const skipped = rate(e.skipped || 0, opened, MIN_OPENS);
      const explain = rate(e.explain || 0, opened, MIN_OPENS);
      const hint = rate(e.hint || 0, opened, MIN_OPENS);
      const score = 3 * (wrong || 0) + 2 * (skipped || 0) + 1.5 * (explain || 0) + (hint || 0);
      return { ...c, opened, answers, wrong, skipped, explain, hint, score };
    })
    .filter((c) => c.score > 0 && c.opened >= MIN_SHOWN)
    .sort((a, b) => b.score - a.score || b.opened - a.opened);
}

const pct = (r) => (r == null ? '   –' : `${String(Math.round(r * 100)).padStart(3)}%`);

/** The report as text: the top cards with their titles. */
function formatReport(ranked, titleOf, { top = 20, weeks } = {}) {
  const lines = [
    `Cards that may need a look${weeks ? ` (last ${weeks} weeks)` : ''}: wrong first answers, skips, "explain differently" and hints, per card.`,
    `Cards opened fewer than ${MIN_SHOWN} times are left out.`,
    '',
    ' #  card          opened  wrong  skip  expl  hint  title',
  ];
  ranked.slice(0, top).forEach((c, i) => {
    lines.push(
      `${String(i + 1).padStart(2)}  ${`${c.topicId} #${c.card + 1}`.padEnd(12)}  ${String(c.opened).padStart(6)}  ${pct(c.wrong)}  ${pct(c.skipped)}  ${pct(c.explain)}  ${pct(c.hint)}  ${titleOf(c.topicId, c.card)}`,
    );
  });
  if (!ranked.length) lines.push('    (no counts yet)');
  return lines.join('\n');
}

module.exports = { sumCards, rankCards, formatReport, MIN_SHOWN };
