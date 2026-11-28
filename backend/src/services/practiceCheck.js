// Verified practice (docs/next-steps-plan.md, Phase 4): an AI-written
// variation of a lesson exercise is kept only if real gcc confirms it. The
// AI writes the exercise; the compiler guarantees the answer.
//
//   predict   runs; the stored output is the real one; exactly one option
//             matches it
//   fillGap   every accepted answer, filled in, compiles and runs
//   spotBug   the program with `fix` on `bugLine` compiles and runs, and the
//             program as shown doesn't (it fails to compile, crashes, or
//             prints something else)
// Plus, for all: no keyboard input (the app runs them without a terminal),
// a main function, short code, ASCII output, and not a copy of the lesson's
// own exercise or of another variation.

const TYPES = ['predict', 'fillGap', 'spotBug'];
const BLANK = '___';
const MAX_LINES = 30;

// Line by line, like the app's comparison: spaces inside a line collapse.
const norm = (s) => String(s).replace(/\r/g, '').split('\n').map((l) => l.replace(/\s+/g, ' ').trim()).join('\n').trim();
const ascii = (s) => !/[^\x00-\x7F]/.test(s);
const nonEmpty = (s) => typeof s === 'string' && s.trim() !== '';

/** Problems with the block's shape, before anything is compiled. */
function shapeProblems(b) {
  const p = [];
  if (!b || !TYPES.includes(b.type)) return [`type must be one of ${TYPES.join(', ')}`];
  if (!nonEmpty(b.code)) return ['no code'];
  if (!/\bint\s+main\s*\(/.test(b.code)) p.push('no main');
  if (b.code.split('\n').length > MAX_LINES) p.push(`longer than ${MAX_LINES} lines`);
  if (/\b(scanf|getchar|gets)\s*\(|\bstdin\b/.test(b.code)) p.push('reads input');
  switch (b.type) {
    case 'predict':
      if (typeof b.output !== 'string') p.push('no output');
      else if (!ascii(b.output)) p.push('output is not ASCII');
      if (!Array.isArray(b.options) || b.options.length !== 3 || !b.options.every((o) => typeof o === 'string')) p.push('needs 3 options');
      else if (new Set(b.options.map(norm)).size !== 3) p.push('options repeat');
      else if (typeof b.output === 'string' && b.options.filter((o) => norm(o) === norm(b.output)).length !== 1) p.push('exactly one option must be the output');
      break;
    case 'fillGap': {
      const blanks = b.code.split(BLANK).length - 1;
      if (blanks < 1) p.push(`no ${BLANK}`);
      if (!Array.isArray(b.answers) || b.answers.length !== blanks || b.answers.some((a) => !Array.isArray(a) || !a.length || !a.every(nonEmpty))) {
        p.push(`one non-empty answer list per blank (${blanks})`);
      }
      if (!Array.isArray(b.hints) || b.hints.length !== blanks || !b.hints.every(nonEmpty)) p.push('one hint per blank');
      break;
    }
    case 'spotBug': {
      const lines = b.code.split('\n');
      if (!Number.isInteger(b.bugLine) || b.bugLine < 1 || b.bugLine > lines.length) p.push('bugLine out of range');
      else if (typeof b.fix !== 'string' || norm(b.fix) === norm(lines[b.bugLine - 1])) p.push('fix must change the bug line');
      if (!nonEmpty(b.explanation)) p.push('no explanation');
      for (const k of Object.keys(b.lineHints || {})) {
        const n = Number(k);
        if (!Number.isInteger(n) || n < 1 || n > lines.length || n === b.bugLine || !nonEmpty(b.lineHints[k])) p.push(`bad line hint ${k}`);
      }
      break;
    }
  }
  return p;
}

const fillGaps = (code, answers) => answers.reduce((c, a) => c.replace(BLANK, a), code);

/**
 * The fix as the whole line: the bug line's indentation, and a `{` ending
 * it or a `}` starting it kept when the fix left them out (models often
 * write just `if (x == 0)` for `if (x = 0) {`).
 */
function fixedLine(original, fix) {
  let line = fix.trim();
  if (/\{\s*$/.test(original) && !/\{\s*$/.test(line)) line += ' {';
  if (/^\s*\}/.test(original) && !/^\}/.test(line)) line = `} ${line}`;
  return /^\s*/.exec(original)[0] + line;
}

/** The program with its bug fixed. */
function fixedProgram(b) {
  const lines = b.code.split('\n');
  return lines.map((l, i) => (i === b.bugLine - 1 ? fixedLine(l, b.fix) : l)).join('\n');
}

/**
 * Checks one variation with the real compiler.
 * @param {object} b  the variation
 * @param {(code: string) => Promise<{status, output, error}>} run  runCode
 * @param {string[]} seen  normalised code of the lesson's exercise and the
 *                         variations kept so far
 * @returns {Promise<string[]>} the problems; empty means keep it
 */
async function checkVariation(b, run, seen = []) {
  const problems = shapeProblems(b);
  if (problems.length) return problems;
  if (seen.includes(norm(b.code))) return ['a copy of an exercise already there'];

  if (b.type === 'predict') {
    const r = await run(b.code);
    if (r.status !== 'SUCCESS') return [`doesn't run: ${r.status}`];
    if (norm(r.output || '') !== norm(b.output)) return [`stored output is wrong (real: ${JSON.stringify(r.output)})`];
    return [];
  }

  if (b.type === 'fillGap') {
    for (let i = 0; i < b.answers.length; i++) {
      for (const alt of b.answers[i]) {
        const answers = b.answers.map((a, k) => (k === i ? alt : a[0]));
        const r = await run(fillGaps(b.code, answers));
        if (r.status !== 'SUCCESS') return [`answer "${alt}" for gap ${i + 1} doesn't work: ${r.status}`];
      }
    }
    return [];
  }

  // spotBug
  const good = await run(fixedProgram(b));
  if (good.status !== 'SUCCESS') return [`the fixed program doesn't work: ${good.status}`];
  const bad = await run(b.code);
  if (bad.status === 'SUCCESS' && norm(bad.output || '') === norm(good.output || '')) return ['the bug changes nothing'];
  return [];
}

module.exports = { TYPES, norm, shapeProblems, checkVariation, fillGaps, fixedLine, fixedProgram };
