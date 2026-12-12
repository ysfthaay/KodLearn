// Every problem that is graded with tests: a correct solution passes in every
// language, and a program that only prints the first answer (printf("12"))
// fails. Reference solutions: test/fixtures/solutions.json.
const test = require('node:test');
const assert = require('node:assert/strict');
const { gradeWithTests } = require('../src/services/testGrader');
const { PASS_THRESHOLD } = require('../src/services/grader');
const { PROBLEMS, getProblem } = require('../src/data/problems');
const SOLUTIONS = require('./fixtures/solutions.json');

const SLOW = { timeout: 300000 };
const cString = (s) => JSON.stringify(s).slice(1, -1).replace(/%/g, '%%');

test('every problem with tests has a reference solution', () => {
  const ids = PROBLEMS.filter((p) => p.tests).map((p) => p.id);
  assert.deepEqual(Object.keys(SOLUTIONS).sort(), ids.sort());
});

for (const id of Object.keys(SOLUTIONS)) {
  test(`problem ${id}: the reference solution passes in tr, en and de; a constant answer fails`, SLOW, async () => {
    for (const lang of ['tr', 'en', 'de']) {
      const p = getProblem(id, lang);
      const ok = await gradeWithTests(SOLUTIONS[id][lang], p, lang);
      assert.ok(ok.accuracy >= PASS_THRESHOLD,
        `${id}/${lang}: ${ok.accuracy} ${JSON.stringify(ok.tests.map((t) => t.passed))} ${JSON.stringify(ok.result.output || ok.result.error)}`);
    }
    const p = getProblem(id);
    const cheat = `#include <stdio.h>\nint main() {\n    printf("${cString(p.tests[0].output)}");\n    return 0;\n}`;
    const bad = await gradeWithTests(cheat, p, 'tr');
    assert.equal(bad.accuracy, 0, `${id}: printing the first answer must not pass`);
    assert.equal(bad.gradeCheck, 'constant');
  });
}
