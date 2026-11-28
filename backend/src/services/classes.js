// Classroom mode (docs/next-steps-plan.md, Phase 7). A teacher creates a
// class, shares its code and assigns lessons and problems; learners join with
// the code and can leave. The teacher sees, per lesson card and per problem,
// how far the class has got, and who has finished each assignment. There are
// no grades or rankings.
//
// Everything goes through the server (Admin SDK): the Firestore rules don't
// open `teachers` or `classes` to clients, so a learner can never read
// classmates' names, and only accounts marked in `teachers/{uid}` (by
// scripts/teacher.js) can create classes.
//
//   teachers/{uid}                 { addedAt }
//   classes/{classId}              { teacherUid, name, code, assignments, createdAt }
//   classes/{classId}/members/{uid} { name, joinedAt }
//   users/{uid}.classIds           the classes the learner is in
//
// Progress comes from what the server already records on the learner's doc:
// completedLessons, completedProblems and lessonProgress (the last card seen),
// plus editorSessions (a problem was opened and worked on).

const { lessonExists, cardCount } = require('../data/lessons');
const { getProblem } = require('../data/problems');

const CODE_LETTERS = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789'; // no 0/O, 1/I/L
const CODE_LENGTH = 6;
const MAX_ASSIGNMENTS = 40;
const MAX_MEMBERS = 200;
const MAX_CLASSES_JOINED = 10;
const MAX_CLASSES_TAUGHT = 20;

class ClassError extends Error {
  /** `code` is what the app shows a message for; `status` the HTTP status. */
  constructor(code, status = 400) {
    super(code);
    this.code = code;
    this.status = status;
  }
}

function cleanName(name) {
  if (typeof name !== 'string') return null;
  const n = name.replace(/\s+/g, ' ').trim();
  return n.length >= 1 && n.length <= 60 ? n : null;
}

/** A join code as typed: case, spaces and dashes don't matter. */
function normaliseCode(code) {
  return typeof code === 'string' ? code.toUpperCase().replace(/[\s-]/g, '') : '';
}

function newCode(random = Math.random) {
  let c = '';
  for (let i = 0; i < CODE_LENGTH; i++) c += CODE_LETTERS[Math.floor(random() * CODE_LETTERS.length)];
  return c;
}

/** Only real lessons and problems, each once, at most MAX_ASSIGNMENTS. */
function cleanAssignments(list) {
  if (!Array.isArray(list) || list.length > MAX_ASSIGNMENTS) return null;
  const seen = new Set();
  const out = [];
  for (const a of list) {
    if (!a || (a.kind !== 'lesson' && a.kind !== 'problem') || typeof a.id !== 'string') return null;
    if (a.kind === 'lesson' ? !lessonExists(a.id) : !getProblem(a.id)) return null;
    const key = `${a.kind}:${a.id}`;
    if (seen.has(key)) continue;
    seen.add(key);
    out.push({ kind: a.kind, id: a.id });
  }
  return out;
}

const userName = (u) => cleanName([u.name, u.surname].filter((x) => typeof x === 'string').join(' ')) || null;

/** Whether the learner has finished an assignment, from their user doc. */
function isDone(user, a) {
  const list = a.kind === 'lesson' ? user.completedLessons : user.completedProblems;
  return Array.isArray(list) && list.includes(a.id);
}

async function isTeacher(db, uid) {
  return (await db.collection('teachers').doc(uid).get()).exists;
}

async function ownClass(db, uid, classId) {
  if (typeof classId !== 'string' || !classId || classId.includes('/')) throw new ClassError('notFound', 404);
  const snap = await db.collection('classes').doc(classId).get();
  if (!snap.exists) throw new ClassError('notFound', 404);
  const c = snap.data();
  if (c.teacherUid !== uid) throw new ClassError('notFound', 404); // not saying it exists
  return { ref: snap.ref || db.collection('classes').doc(classId), data: c };
}

async function createClass(db, uid, name, random = Math.random) {
  if (!(await isTeacher(db, uid))) throw new ClassError('notTeacher', 403);
  const n = cleanName(name);
  if (!n) throw new ClassError('badName');
  const taught = await db.collection('classes').where('teacherUid', '==', uid).get();
  if (taught.size >= MAX_CLASSES_TAUGHT) throw new ClassError('tooManyClasses');
  let code;
  for (let i = 0; i < 10 && !code; i++) {
    const c = newCode(random);
    if ((await db.collection('classes').where('code', '==', c).get()).empty) code = c;
  }
  if (!code) throw new ClassError('tryAgain', 503);
  const ref = db.collection('classes').doc();
  await ref.set({ teacherUid: uid, name: n, code, assignments: [], createdAt: new Date() });
  return { id: ref.id, name: n, code };
}

async function joinClass(db, uid, rawCode) {
  const code = normaliseCode(rawCode);
  if (code.length !== CODE_LENGTH) throw new ClassError('badCode', 404);
  const found = await db.collection('classes').where('code', '==', code).get();
  if (found.empty) throw new ClassError('badCode', 404);
  const doc = found.docs[0];
  const c = doc.data();
  if (c.teacherUid === uid) throw new ClassError('ownClass');
  const userRef = db.collection('users').doc(uid);
  const user = (await userRef.get()).data() || {};
  const classIds = Array.isArray(user.classIds) ? user.classIds : [];
  if (classIds.includes(doc.id)) return { id: doc.id, name: c.name };
  if (classIds.length >= MAX_CLASSES_JOINED) throw new ClassError('tooManyJoined');
  const members = await db.collection('classes').doc(doc.id).collection('members').get();
  if (members.size >= MAX_MEMBERS) throw new ClassError('classFull');
  await db.collection('classes').doc(doc.id).collection('members').doc(uid).set({ name: userName(user), joinedAt: new Date() });
  await userRef.set({ classIds: [...classIds, doc.id] }, { merge: true });
  return { id: doc.id, name: c.name };
}

async function leaveClass(db, uid, classId) {
  const userRef = db.collection('users').doc(uid);
  const user = (await userRef.get()).data() || {};
  const classIds = Array.isArray(user.classIds) ? user.classIds : [];
  if (typeof classId !== 'string' || !classIds.includes(classId)) throw new ClassError('notFound', 404);
  await db.collection('classes').doc(classId).collection('members').doc(uid).delete();
  await userRef.set({ classIds: classIds.filter((c) => c !== classId) }, { merge: true });
}

/** The classes a learner is in (with their own progress) and the ones they teach. */
async function myClasses(db, uid) {
  const user = (await db.collection('users').doc(uid).get()).data() || {};
  const teacher = await isTeacher(db, uid);
  const teaching = [];
  if (teacher) {
    const snap = await db.collection('classes').where('teacherUid', '==', uid).get();
    for (const d of snap.docs) {
      const c = d.data();
      const members = await db.collection('classes').doc(d.id).collection('members').get();
      teaching.push({ id: d.id, name: c.name, code: c.code, members: members.size, assignments: (c.assignments || []).length });
    }
    teaching.sort((a, b) => a.name.localeCompare(b.name));
  }
  const joined = [];
  for (const id of Array.isArray(user.classIds) ? user.classIds : []) {
    const snap = await db.collection('classes').doc(id).get();
    if (!snap.exists) continue; // deleted by the teacher
    const c = snap.data();
    const t = (await db.collection('users').doc(c.teacherUid).get()).data() || {};
    joined.push({
      id,
      name: c.name,
      teacher: userName(t),
      assignments: (c.assignments || []).map((a) => ({ ...a, done: isDone(user, a) })),
    });
  }
  return { isTeacher: teacher, teaching, joined };
}

async function setAssignments(db, uid, classId, list) {
  const { ref } = await ownClass(db, uid, classId);
  const clean = cleanAssignments(list);
  if (!clean) throw new ClassError('badAssignments');
  await ref.set({ assignments: clean }, { merge: true });
  return clean;
}

async function renameClass(db, uid, classId, name) {
  const { ref } = await ownClass(db, uid, classId);
  const n = cleanName(name);
  if (!n) throw new ClassError('badName');
  await ref.set({ name: n }, { merge: true });
}

/**
 * The teacher's view: who has finished each assignment, and per assigned
 * lesson how many learners reached each card. Learners whose account is gone
 * are dropped (and removed from the class).
 */
async function classReport(db, uid, classId) {
  const { data: c } = await ownClass(db, uid, classId);
  const assignments = c.assignments || [];
  const memberSnap = await db.collection('classes').doc(classId).collection('members').get();
  const members = [];
  for (const m of memberSnap.docs) {
    const userSnap = await db.collection('users').doc(m.id).get();
    const user = userSnap.exists ? userSnap.data() : null;
    if (!user || !(Array.isArray(user.classIds) && user.classIds.includes(classId))) {
      await db.collection('classes').doc(classId).collection('members').doc(m.id).delete();
      continue;
    }
    const opened = new Set();
    for (const a of assignments.filter((x) => x.kind === 'problem')) {
      if ((await db.collection('users').doc(m.id).collection('editorSessions').doc(a.id).get()).exists) opened.add(a.id);
    }
    members.push({ uid: m.id, name: m.data().name || userName(user), user, opened });
  }
  members.sort((a, b) => (a.name || '').localeCompare(b.name || ''));

  const lessons = assignments.filter((a) => a.kind === 'lesson').map((a) => {
    const cards = cardCount(a.id);
    const reached = Array(cards).fill(0);
    let done = 0;
    for (const m of members) {
      const finished = isDone(m.user, a);
      if (finished) done++;
      const last = finished ? cards - 1 : Number((m.user.lessonProgress || {})[a.id]);
      if (Number.isInteger(last) && last >= 0) for (let i = 0; i <= Math.min(last, cards - 1); i++) reached[i]++;
    }
    return { id: a.id, cards, reached, done };
  });
  const problems = assignments.filter((a) => a.kind === 'problem').map((a) => {
    let done = 0;
    let started = 0;
    for (const m of members) {
      if (isDone(m.user, a)) done++;
      else if (m.opened.has(a.id)) started++;
    }
    return { id: a.id, done, started };
  });
  return {
    id: classId,
    name: c.name,
    code: c.code,
    assignments,
    members: members.map((m) => ({ uid: m.uid, name: m.name, done: assignments.map((a) => isDone(m.user, a)) })),
    lessons,
    problems,
  };
}

/** Takes a learner out of the teacher's class. */
async function removeMember(db, uid, classId, memberUid) {
  await ownClass(db, uid, classId);
  if (typeof memberUid !== 'string' || !memberUid || memberUid.includes('/')) throw new ClassError('notFound', 404);
  await db.collection('classes').doc(classId).collection('members').doc(memberUid).delete();
  const userRef = db.collection('users').doc(memberUid);
  const user = (await userRef.get()).data();
  if (user && Array.isArray(user.classIds)) {
    await userRef.set({ classIds: user.classIds.filter((c) => c !== classId) }, { merge: true });
  }
}

async function deleteClass(db, uid, classId) {
  const { ref } = await ownClass(db, uid, classId);
  const members = await db.collection('classes').doc(classId).collection('members').get();
  for (const m of members.docs) await removeMember(db, uid, classId, m.id);
  await ref.delete();
}

module.exports = {
  ClassError,
  CODE_LENGTH,
  MAX_ASSIGNMENTS,
  normaliseCode,
  newCode,
  cleanAssignments,
  isTeacher,
  createClass,
  joinClass,
  leaveClass,
  myClasses,
  setAssignments,
  renameClass,
  classReport,
  removeMember,
  deleteClass,
};
