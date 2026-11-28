// Classroom mode (docs/next-steps-plan.md, Phase 7): only accounts marked
// here can create classes.
//   node scripts/teacher.js add ayse@okul.edu.tr
//   node scripts/teacher.js remove ayse@okul.edu.tr
//   node scripts/teacher.js list
const { admin, db } = require('../src/config/firebase');

(async () => {
  const [cmd, email] = process.argv.slice(2);
  if (cmd === 'list') {
    const snap = await db.collection('teachers').get();
    for (const d of snap.docs) {
      const u = await admin.auth().getUser(d.id).catch(() => null);
      console.log(`${u ? u.email : '(deleted account)'}  ${d.id}`);
    }
    if (snap.empty) console.log('No teachers yet.');
    return;
  }
  if (!['add', 'remove'].includes(cmd) || !email) {
    console.log('Usage: node scripts/teacher.js add|remove <email> · node scripts/teacher.js list');
    process.exitCode = 1;
    return;
  }
  const user = await admin.auth().getUserByEmail(email);
  const ref = db.collection('teachers').doc(user.uid);
  if (cmd === 'add') {
    await ref.set({ addedAt: new Date() });
    console.log(`${email} can now create classes.`);
  } else {
    await ref.delete();
    console.log(`${email} can no longer create classes (existing classes stay).`);
  }
})().catch((e) => {
  console.error(e.message);
  process.exitCode = 1;
});
