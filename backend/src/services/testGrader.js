// Grading with test cases (problems with a `tests` list, see data/problems.js).
//
// A problem graded against one fixed output can be "solved" by printing the
// answer (printf("12")). With tests the program is run once per test, with
// the test's input on stdin, so it has to compute the answer.
//
// Each test goes through runCode, the same path as every other run, so the
// sandbox (when there is one) applies to tests too.

const { runCode, readsInput } = require('./codeRunner');
const { gradeDetails, PASS_THRESHOLD } = require('./grader');
const { t } = require('../i18n');

// What a learner may see of a test's output: enough to compare, not a dump.
const MAX_SHOWN_OUTPUT = 2000;

// Outputs compared for "the same every time": whitespace doesn't count.
const _norm = (s) => (s || '').replace(/\s+/g, ' ').trim();

// What a test's input looks like to the learner: what is typed, or for a
// file problem the file it reads ("veri.txt: Merhaba").
function displayInput(test) {
  if (test.input) return test.input;
  return Object.entries(test.files || {}).map(([name, content]) => `${name}: ${String(content).trim()}`).join(', ');
}

const _clip = (s) => (typeof s === 'string' && s.length > MAX_SHOWN_OUTPUT ? `${s.slice(0, MAX_SHOWN_OUTPUT)}…` : s);

/**
 * Runs `code` once per test of `problem` and grades every run.
 *
 * Returns:
 *   accuracy   100-style score: the weakest test's score when every test
 *              passed; otherwise the share of tests passed, kept below the
 *              pass threshold.
 *   gradeCheck the check that decided the weakest passing test, or 'tests'
 *   result     one run to show and compare in the editor: the first visible
 *              test that failed, else the first visible test. Never a hidden
 *              test's, so its input and expected output stay hidden.
 *   expectedOutput  that shown test's expected output
 *   tests      per test, in order: { hidden, passed } and, for visible tests
 *              only, { input, expected, actual, status }
 *   summary    plain text for Koda's prompt, without hidden inputs or outputs
 */
async function gradeWithTests(code, problem, lang = 'tr') {
  const tests = problem.tests;
  const runs = [];
  let stop = null; // a compile error or timeout ends the remaining tests

  for (const test of tests) {
    if (stop) {
      runs.push({ test, result: stop, score: 0, check: null });
      continue;
    }
    const result = await runCode(code, test.input || '', lang, { files: test.files });
    if (result.status === 'COMPILE_ERROR') stop = result;
    // A program that hangs would hang on every test; don't wait 10 s each.
    if (result.status === 'RUNTIME_ERROR' && result.error === t(lang, 'timeout')) stop = result;

    let score = 0;
    let check = null;
    if (result.status === 'SUCCESS') {
      ({ score, check } = gradeDetails(test.output, result.output || '', lang));
    }
    runs.push({ test, result, score, check });
  }

  // A program that prints the same thing for every input isn't using the
  // input (printf("12")). A test that matches is a coincidence, not a pass:
  // none of them count, and the learner is told why.
  const constantOutput = runs.length >= 2
    && runs.every((r) => r.result.status === 'SUCCESS')
    && new Set(runs.map((r) => _norm(r.result.output))).size === 1
    && new Set(tests.map((x) => _norm(x.output))).size > 1;
  if (constantOutput) {
    for (const r of runs) {
      if (r.score >= PASS_THRESHOLD) r.coincidental = true;
      r.score = 0;
    }
  }

  const passedRuns = runs.filter((r) => r.score >= PASS_THRESHOLD);
  const allPassed = passedRuns.length === runs.length;

  let accuracy;
  let gradeCheck;
  if (allPassed) {
    const weakest = runs.reduce((a, b) => (b.score < a.score ? b : a));
    accuracy = weakest.score;
    gradeCheck = weakest.check;
  } else if (constantOutput) {
    accuracy = 0;
    gradeCheck = 'constant';
  } else {
    accuracy = Math.min(PASS_THRESHOLD - 1, Math.round((100 * passedRuns.length) / runs.length));
    gradeCheck = 'tests';
  }

  const visible = runs.filter((r) => !r.test.hidden);
  // A coincidental match isn't the interesting one to compare.
  const shown = visible.find((r) => r.score < PASS_THRESHOLD && !r.coincidental)
    || visible.find((r) => r.score < PASS_THRESHOLD) || visible[0] || null;

  const publicTests = runs.map((r) => (r.test.hidden
    ? { hidden: true, passed: r.score >= PASS_THRESHOLD }
    : {
      hidden: false,
      passed: r.score >= PASS_THRESHOLD,
      input: displayInput(r.test),
      expected: r.test.output,
      actual: _clip(r.result.output),
      status: r.result.status,
      // Only on visible tests: on a hidden one it would give away that the
      // hidden expected output equals this program's output.
      ...(r.coincidental ? { coincidental: true } : {}),
    }));

  // For Koda: which visible tests failed and how; hidden ones only counted.
  const lines = [`Test sonuçları: ${passedRuns.length}/${runs.length} test geçti.`];
  const reads = readsInput(code);
  if (constantOutput) {
    const same = JSON.stringify(_clip(_norm(runs[0].result.output)));
    lines.push(reads
      ? `- Program girdiyi okuyor ama her girdide aynı çıktıyı verdi (${same}): okuduğu değişkenleri hesapta kullanmıyor gibi. Bu yüzden tutan testler de geçmiş sayılmadı. Öğrenciye okuduğu değerlerin hesaba girip girmediğine bakmasını söyle; cevabı söyleme.`
      : `- Kodda klavyeden okuma (scanf gibi) yok ve program her girdide aynı çıktıyı verdi (${same}): değerler kodda sabit yazılı. Bu yüzden tutan testler de geçmiş sayılmadı. Hesaplaması doğruysa bunu takdir et, sonra değerleri klavyeden okuması gerektiğini fark ettir; cevabı söyleme.`);
  }
  for (const [i, r] of runs.entries()) {
    if (r.score >= PASS_THRESHOLD || r.test.hidden || r.coincidental) continue;
    const got = r.result.status === 'SUCCESS' ? JSON.stringify(_clip(r.result.output) || '') : r.result.status;
    lines.push(`- Test ${i + 1}: girdi ${JSON.stringify(displayInput(r.test).trim())}, beklenen ${JSON.stringify(r.test.output.trim())}, öğrencinin çıktısı ${got}.`);
  }
  const hiddenFailed = runs.filter((r) => r.test.hidden && r.score < PASS_THRESHOLD).length;
  if (hiddenFailed > 0) {
    lines.push(`- Gizli testlerden ${hiddenFailed} tanesi geçmedi. Gizli testlerin girdilerini bilmiyorsun ve tahmin etme; öğrenciyi farklı girdileri (negatif sayılar, sıfır, büyük sayılar) kendisinin denemesi için yönlendir.`);
  }
  if (allPassed) lines.push('Bütün testler geçti; problem çözüldü.');

  return {
    accuracy,
    gradeCheck,
    result: shown ? shown.result : runs[0].result,
    expectedOutput: shown ? shown.test.output : null,
    tests: publicTests,
    constantOutput,
    // Whether the code calls scanf, getchar, fgets, …: lets the editor tell
    // "no input at all" apart from "reads input but doesn't use it".
    readsInput: reads,
    summary: lines.join('\n'),
  };
}

module.exports = { gradeWithTests, displayInput };
