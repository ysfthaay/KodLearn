// Classroom mode (docs/next-steps-plan.md, Phase 7): who may do what, what
// each side sees, and the teacher's report. An in-memory Firestore stands in.
const test = require('node:test');
const assert = require('node:assert/strict');
const classes = require('../src/services/classes');

function memoryDb() {
  const docs = new Map(); // path → data
  let auto = 0;
  const snap = (path) => ({
    id: path.split('/').pop(),
    exists: docs.has(path),
    data: () => (docs.has(path) ? structuredClone(docs.get(path)) : undefined),
    ref: doc(path),
  });
  function doc(path) {
    return {
      id: path.split('/').pop(),
      get: async () => snap(path),
      set: async (data, opts) => docs.set(path, opts && opts.merge ? { ...(docs.get(path) || {}), ...structuredClone(data) } : structuredClone(data)),
      delete: async () => docs.delete(path),
      collection: (c) => collection(`${path}/${c}`),
    };
  }
  function query(prefix, filters) {
    const depth = prefix.split('/').length + 1;
    const get = async () => {
      const found = [...docs.keys()]
        .filter((p) => p.startsWith(`${prefix}/`) && p.split('/').length === depth)
        .filter((p) => filters.every(([f, v]) => docs.get(p)[f] === v))
        .map(snap);
      return { docs: found, size: found.length, empty: found.length === 0 };
    };
    return { get, where: (f, op, v) => query(prefix, [...filters, [f, v]]) };
  }
  function collection(path) {
    return { doc: (id) => doc(`${path}/${id ?? `auto${++auto}`}`), ...query(path, []) };
  }
  return { docs, collection };
}

async function setup() {
  const db = memoryDb();
  await db.collection('teachers').doc('t1').set({ addedAt: 1 });
  await db.collection('users').doc('t1').set({ name: 'Ayşe', surname: 'Hoca' });
  await db.collection('users').doc('a').set({ name: 'Ali', surname: 'Kaya', completedLessons: ['ch1-t1'], lessonProgress: { 'ch1-t2': 2 } });
  await db.collection('users').doc('b').set({ name: 'Ece', completedProblems: ['1'] });
  return db;
}

const rejects = (p, code) => assert.rejects(p, (e) => e instanceof classes.ClassError && e.code === code);

test('only marked teachers create classes; codes are short and unambiguous', async () => {
  const db = await setup();
  await rejects(classes.createClass(db, 'a', '9-A'), 'notTeacher');
  const c = await classes.createClass(db, 't1', '  9-A   Sınıfı ');
  assert.equal(c.name, '9-A Sınıfı');
  assert.match(c.code, /^[A-HJKMNP-Z2-9]{6}$/);
  await rejects(classes.createClass(db, 't1', ''), 'badName');
});

test('learners join with the code (any case, spaces), once; the teacher can\'t join their own', async () => {
  const db = await setup();
  const c = await classes.createClass(db, 't1', '9-A');
  const typed = `${c.code.slice(0, 3).toLowerCase()} ${c.code.slice(3)}`;
  assert.deepEqual(await classes.joinClass(db, 'a', typed), { id: c.id, name: '9-A' });
  await classes.joinClass(db, 'a', c.code);
  assert.deepEqual((await db.collection('users').doc('a').get()).data().classIds, [c.id]);
  await rejects(classes.joinClass(db, 'a', 'ZZZZZZ'), 'badCode');
  await rejects(classes.joinClass(db, 't1', c.code), 'ownClass');
});

test('a learner sees the class, the teacher and their own progress, never classmates', async () => {
  const db = await setup();
  const c = await classes.createClass(db, 't1', '9-A');
  await classes.setAssignments(db, 't1', c.id, [{ kind: 'lesson', id: 'ch1-t1' }, { kind: 'problem', id: '1' }]);
  await classes.joinClass(db, 'a', c.code);
  await classes.joinClass(db, 'b', c.code);
  const mine = await classes.myClasses(db, 'a');
  assert.equal(mine.isTeacher, false);
  assert.deepEqual(mine.joined, [{
    id: c.id,
    name: '9-A',
    teacher: 'Ayşe Hoca',
    assignments: [{ kind: 'lesson', id: 'ch1-t1', done: true }, { kind: 'problem', id: '1', done: false }],
  }]);
  assert.doesNotMatch(JSON.stringify(mine), /Ece/);
  await rejects(classes.classReport(db, 'a', c.id), 'notFound');
});

test('assignments must be real lessons and problems', async () => {
  const db = await setup();
  const c = await classes.createClass(db, 't1', '9-A');
  await rejects(classes.setAssignments(db, 't1', c.id, [{ kind: 'lesson', id: 'ch9-t9' }]), 'badAssignments');
  await rejects(classes.setAssignments(db, 't1', c.id, [{ kind: 'problem', id: '999' }]), 'badAssignments');
  assert.deepEqual(await classes.setAssignments(db, 't1', c.id, [{ kind: 'problem', id: '2' }, { kind: 'problem', id: '2' }]), [{ kind: 'problem', id: '2' }]);
  await rejects(classes.setAssignments(db, 'a', c.id, []), 'notFound');
});

test('the teacher\'s report: who finished, how far each card got, problems started', async () => {
  const db = await setup();
  const c = await classes.createClass(db, 't1', '9-A');
  await classes.setAssignments(db, 't1', c.id, [{ kind: 'lesson', id: 'ch1-t2' }, { kind: 'problem', id: '1' }, { kind: 'problem', id: '2' }]);
  await classes.joinClass(db, 'a', c.code);
  await classes.joinClass(db, 'b', c.code);
  await db.collection('users').doc('a').collection('editorSessions').doc('2').set({ code: 'x' });
  const r = await classes.classReport(db, 't1', c.id);
  assert.deepEqual(r.members.map((m) => [m.name, m.done]), [['Ali Kaya', [false, false, false]], ['Ece', [false, true, false]]]);
  assert.deepEqual(r.lessons[0].reached.slice(0, 4), [1, 1, 1, 0]);
  assert.equal(r.lessons[0].done, 0);
  assert.deepEqual(r.problems, [{ id: '1', done: 1, started: 0 }, { id: '2', done: 0, started: 1 }]);
});

test('leaving, being removed, a deleted account and a deleted class', async () => {
  const db = await setup();
  const c = await classes.createClass(db, 't1', '9-A');
  await classes.joinClass(db, 'a', c.code);
  await classes.joinClass(db, 'b', c.code);
  await classes.leaveClass(db, 'a', c.id);
  assert.deepEqual((await db.collection('users').doc('a').get()).data().classIds, []);
  await classes.removeMember(db, 't1', c.id, 'b');
  assert.equal((await classes.classReport(db, 't1', c.id)).members.length, 0);

  await classes.joinClass(db, 'a', c.code);
  db.docs.delete('users/a'); // the learner deleted their account
  assert.equal((await classes.classReport(db, 't1', c.id)).members.length, 0);
  assert.equal(db.docs.has(`classes/${c.id}/members/a`), false, 'their name is gone too');

  await classes.joinClass(db, 'b', c.code);
  await classes.deleteClass(db, 't1', c.id);
  assert.deepEqual((await db.collection('users').doc('b').get()).data().classIds, []);
  assert.deepEqual((await classes.myClasses(db, 'b')).joined, []);
});
