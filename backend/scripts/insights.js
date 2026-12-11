// Prints the card insights report (docs/next-steps-plan.md, Phase 3):
//   cd backend && node scripts/insights.js [weeks=4] [top=20]
// Needs the same Firebase credentials as the server.
require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const fs = require('fs');
const path = require('path');
const { db } = require('../src/config/firebase');
const { weekKey } = require('../src/services/insights');
const { rankCards, formatReport } = require('../src/services/insightsReport');

const weeks = Number(process.argv[2]) || 4;
const top = Number(process.argv[3]) || 20;

function titles() {
  const dir = path.join(__dirname, '..', '..', 'content', 'lessons', 'tr');
  const all = {};
  for (const f of fs.existsSync(dir) ? fs.readdirSync(dir) : []) Object.assign(all, JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8')).topics);
  return (topicId, card) => all[topicId]?.cards[card]?.title ?? '';
}

(async () => {
  const docs = [];
  for (let i = 0; i < weeks; i++) {
    const d = new Date();
    d.setDate(d.getDate() - 7 * i);
    const snap = await db.collection('insights').doc(weekKey(d)).collection('cards').get();
    snap.forEach((doc) => docs.push(doc.data()));
  }
  console.log(formatReport(rankCards(docs), titles(), { top, weeks }));
  process.exit(0);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
