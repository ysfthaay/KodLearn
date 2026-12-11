// Verified practice (docs/next-steps-plan.md, Phase 4): an AI-written
// variation of a lesson exercise is kept only if real gcc confirms it. The
// AI writes the exercise; the compiler guarantees the answer.
//
//   predict   runs; the stored output is the real one; with options (a
//             typed answer has none), exactly one matches it
//   fillGap   every accepted answer, filled in, compiles and runs (with
//             FILL_INPUT typed in, if it reads input like its lesson)
//   spotBug   the program with `fix` in place of line `fixLine` (the bug
//             line unless the fix belongs elsewhere, such as dropping a
//             `const`; one or more lines) compiles and runs, and the
//             program as shown doesn't (it fails to compile, crashes, or
//             prints something else)
// Plus, for all: a main function, short code, ASCII output, and not a copy
// of the lesson's own exercise or of another variation; no keyboard input
// for predict (the app shows its output without a terminal). Fill-the-gap
// and spot-the-bug may read input like their lesson (a missing `&` in
// `scanf`); they're run with FILL_INPUT typed in.

const TYPES = ['predict', 'fillGap', 'spotBug'];
const BLANK = '___';
const MAX_LINES = 30;
/** What a fill-the-gap or spot-the-bug that reads input gets typed in when it's checked. */
const FILL_INPUT = '5\n'.repeat(8);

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
  if (b.type === 'predict' && /\b(scanf|getchar|gets)\s*\(|\bstdin\b/.test(b.code)) p.push('reads input');
  switch (b.type) {
    case 'predict':
      if (typeof b.output !== 'string') p.push('no output');
      else if (!ascii(b.output)) p.push('output is not ASCII');
      if (b.options === undefined) break; // a typed answer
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
      else if (Array.isArray(b.answers) && b.hints.some((h, i) => (b.answers[i] || []).some((a) => givesAway(h, a)))) {
        p.push('a hint gives the answer away');
      }
      break;
    }
    case 'spotBug': {
      const lines = b.code.split('\n');
      if (!Number.isInteger(b.bugLine) || b.bugLine < 1 || b.bugLine > lines.length) p.push('bugLine out of range');
      else if (b.fixLine !== undefined && (!Number.isInteger(b.fixLine) || b.fixLine < 1 || b.fixLine > lines.length)) p.push('fixLine out of range');
      else if (typeof b.fix !== 'string' || !b.fix.trim() || norm(b.fix) === norm(lines[(b.fixLine ?? b.bugLine) - 1])) p.push('fix must change the bug line');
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

/** The first line of a failed run's error, for the generator's --verbose. */
const why = (r) => {
  const line = String(r.error || '').split('\n').find((l) => l.trim());
  return line ? ` (${line.trim().slice(0, 160)})` : '';
};

/** Whether a hint contains the answer itself (`float`, `i++`), not just a clue. */
function givesAway(hint, answer) {
  const a = String(answer).trim();
  if (!a) return false;
  const esc = a.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  // Whole words for names and keywords; anywhere for symbols such as `i++`.
  const re = /^\w+$/.test(a) ? new RegExp(`(^|[^\\w])${esc}([^\\w]|$)`, 'i') : new RegExp(esc, 'i');
  return re.test(String(hint));
}

/** Answers that mean the same as [a] in C, to try with the real compiler. */
function equivalents(a) {
  const t = String(a).trim();
  const swap = { float: ['double'], double: ['float'], '%d': ['%i'], '%i': ['%d'], '%lf': ['%f'] };
  if (swap[t]) return swap[t];
  let m = /^(\w+)\s*\+\+$/.exec(t) || /^\+\+\s*(\w+)$/.exec(t) || /^(\w+)\s*\+=\s*1$/.exec(t) || /^(\w+)\s*=\s*\1\s*\+\s*1$/.exec(t);
  if (m) return [`${m[1]}++`, `++${m[1]}`, `${m[1]} += 1`, `${m[1]} = ${m[1]} + 1`];
  m = /^(\w+)\s*--$/.exec(t) || /^--\s*(\w+)$/.exec(t) || /^(\w+)\s*-=\s*1$/.exec(t) || /^(\w+)\s*=\s*\1\s*-\s*1$/.exec(t);
  if (m) return [`${m[1]}--`, `--${m[1]}`, `${m[1]} -= 1`, `${m[1]} = ${m[1]} - 1`];
  return [];
}

/**
 * A fill-the-gap with every equivalent answer the real compiler confirms
 * (same output as the first answer) added, so a learner who writes
 * `double` where the AI only listed `float` isn't marked wrong.
 */
async function widenAnswers(b, run) {
  if (b.type !== 'fillGap') return b;
  const base = await run(fillGaps(b.code, b.answers.map((a) => a[0])), FILL_INPUT);
  if (base.status !== 'SUCCESS') return b;
  const answers = b.answers.map((a) => [...a]);
  for (let i = 0; i < answers.length; i++) {
    const have = new Set(answers[i].map((x) => x.replace(/\s+/g, '')));
    for (const alt of answers[i].flatMap(equivalents)) {
      if (have.has(alt.replace(/\s+/g, ''))) continue;
      const r = await run(fillGaps(b.code, answers.map((a, k) => (k === i ? alt : a[0]))), FILL_INPUT);
      if (r.status === 'SUCCESS' && norm(r.output || '') === norm(base.output || '')) {
        answers[i].push(alt);
        have.add(alt.replace(/\s+/g, ''));
      }
    }
  }
  return { ...b, answers };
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

/**
 * The program with its bug fixed: line `fixLine` (default `bugLine`)
 * replaced by `fix`, which may be several lines (a missing `p++;` or
 * base case added), each at that line's indentation.
 */
function fixedProgram(b) {
  const lines = b.code.split('\n');
  const at = (b.fixLine ?? b.bugLine) - 1;
  const fix = b.fix.trim().split('\n').map((l) => l.trim());
  if (fix.length === 1) return lines.map((l, i) => (i === at ? fixedLine(l, fix[0]) : l)).join('\n');
  const indent = /^\s*/.exec(lines[at])[0];
  if (/\{\s*$/.test(lines[at]) && !/\{\s*$/.test(fix[fix.length - 1])) fix[fix.length - 1] += ' {';
  if (/^\s*\}/.test(lines[at]) && !/^\}/.test(fix[0])) fix[0] = `} ${fix[0]}`;
  return [...lines.slice(0, at), ...fix.map((l) => indent + l), ...lines.slice(at + 1)].join('\n');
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
    if (r.status !== 'SUCCESS') return [`doesn't run: ${r.status}${why(r)}`];
    if (norm(r.output || '') !== norm(b.output)) return [`stored output is wrong (real: ${JSON.stringify(r.output)})`];
    return [];
  }

  if (b.type === 'fillGap') {
    for (let i = 0; i < b.answers.length; i++) {
      for (const alt of b.answers[i]) {
        const answers = b.answers.map((a, k) => (k === i ? alt : a[0]));
        const r = await run(fillGaps(b.code, answers), FILL_INPUT);
        if (r.status !== 'SUCCESS') return [`answer "${alt}" for gap ${i + 1} doesn't work: ${r.status}${why(r)}`];
      }
    }
    return [];
  }

  // spotBug
  const good = await run(fixedProgram(b), FILL_INPUT);
  if (good.status !== 'SUCCESS') return [`the fixed program doesn't work: ${good.status}${why(good)}`];
  const bad = await run(b.code, FILL_INPUT);
  if (bad.status === 'SUCCESS' && norm(bad.output || '') === norm(good.output || '')) return ['the bug changes nothing'];
  return [];
}

module.exports = { TYPES, FILL_INPUT, norm, shapeProblems, checkVariation, fillGaps, fixedLine, fixedProgram, givesAway, equivalents, widenAnswers };
