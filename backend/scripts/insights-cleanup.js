// Deletes card insights older than 12 months (docs/kvkk-review.md, finding 6):
//   cd backend && node scripts/insights-cleanup.js          # lists what would go
//   cd backend && node scripts/insights-cleanup.js --delete # deletes it
// Run it regularly (for example monthly, from cron or a scheduled job).
require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const { db } = require('../src/config/firebase');
const { weeksToDelete, KEEP_WEEKS } = require('../src/services/insights');

(async () => {
  const doDelete = process.argv.includes('--delete');
  const weeks = (await db.collection('insights').listDocuments()).map((ref) => ref.id);
  const old = weeksToDelete(weeks);
  console.log(`${weeks.length} weeks stored; ${old.length} older than ${KEEP_WEEKS} weeks${old.length ? `: ${old.join(', ')}` : ''}.`);
  if (!doDelete) {
    if (old.length) console.log('Nothing deleted. Run again with --delete to delete them.');
    process.exit(0);
  }
  for (const id of old) {
    const week = db.collection('insights').doc(id);
    const cards = await week.collection('cards').listDocuments();
    for (let i = 0; i < cards.length; i += 400) {
      const batch = db.batch();
      cards.slice(i, i + 400).forEach((c) => batch.delete(c));
      await batch.commit();
    }
    await week.delete();
    console.log(`Deleted ${id} (${cards.length} cards).`);
  }
  process.exit(0);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
