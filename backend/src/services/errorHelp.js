// Compiler error help (docs/next-steps-plan.md, Phase 1): turns gcc's or
// clang's output into a few help items, `{kind, line, name?, header?,
// warning?}`. The app shows each kind's text (content/errors/<lang>.json)
// and links the lesson card that teaches the fix. Patterns and kinds come
// from content/errors.mjs through the generated data/error-help.json.

const { kinds, headers } = require('../data/error-help.json');

const KINDS = kinds.map((k) => ({ ...k, regexes: k.patterns.map((p) => new RegExp(p)) }));
const HEADER_OF = Object.fromEntries(Object.entries(headers).flatMap(([h, fns]) => fns.map((f) => [f, h])));
const DIAGNOSTIC = /^[^\s:]*\.c:(\d+):(\d+): (fatal error|error|warning): (.*)$/;
const MAX_ITEMS = 3;
const CAUSE_WARNINGS = new Set(['missing-include', 'unterminated-string']);

// gcc uses ‘ ’ in a UTF-8 locale and ' otherwise; clang uses '.
const plainQuotes = (s) => s.replace(/[‘’]/g, "'");

function classify(message) {
  for (const kind of KINDS) {
    for (const re of kind.regexes) {
      const m = re.exec(message);
      if (m) return { kind, groups: m.groups || {} };
    }
  }
  return null;
}

/** The line a missing `;` belongs to: when the compiler points at the first
 *  token of a line, the `;` was due at the end of the line before. */
function lineFor(kind, line, column, sourceLines) {
  if (!kind.prevLine) return line;
  const text = sourceLines[line - 1] ?? '';
  const firstToken = text.search(/\S/) + 1;
  if (firstToken <= 0 || column > firstToken) return line;
  for (let l = line - 1; l >= 1; l--) if ((sourceLines[l - 1] ?? '').trim() !== '') return l;
  return line;
}

/**
 * @param {string} output  the compiler's (and linker's) messages
 * @param {string} code    the learner's source, for line checks
 * @param {boolean} built  whether a program came out; only then are
 *                         warnings marked as warnings (the program still runs)
 * @returns {Array<{kind:string, line?:number, name?:string, header?:string, warning?:boolean}>}
 */
function errorHelp(output, code = '', built = false) {
  const sourceLines = String(code).split('\n');
  const lines = plainQuotes(String(output || '')).split('\n');
  const diagnostics = lines.map((l) => DIAGNOSTIC.exec(l)).filter(Boolean)
    .map((m) => ({ line: Number(m[1]), column: Number(m[2]), severity: m[3], message: m[4] }));
  // When the code doesn't compile, warnings are often side effects of the
  // error (clang suggests a different name, then warns about it), so only
  // errors count, plus the warnings that are the real cause: gcc's implicit
  // declaration (it ends in a link error) and clang's unclosed quote.
  const failed = diagnostics.some((d) => d.severity !== 'warning');
  const items = [];
  const seen = new Set();
  const add = (item) => {
    const key = `${item.kind}:${item.line ?? ''}`;
    if (seen.has(key) || items.length >= MAX_ITEMS) return;
    seen.add(key);
    items.push(item);
  };

  for (const d of diagnostics) {
    const found = classify(d.message);
    if (!found) continue;
    let { kind, groups } = found;
    if (failed && d.severity === 'warning' && !CAUSE_WARNINGS.has(kind.id)) continue;
    const item = { kind: kind.id };
    if (!kind.noLine) item.line = lineFor(kind, d.line, d.column, sourceLines);
    if (built && d.severity === 'warning') item.warning = true;

    if (kind.id === 'missing-include') {
      const header = HEADER_OF[groups.name];
      if (header) Object.assign(item, { name: groups.name, header });
      else Object.assign(item, { kind: 'unknown-function', name: groups.name });
    } else if (kind.id === 'format-mismatch') {
      const scanf = /\bscanf\s*\(/.test(sourceLines[d.line - 1] ?? '');
      if (scanf && /\*\s*$/.test(groups.type || '')) item.kind = 'scanf-missing-address';
    } else if (groups.name) {
      item.name = groups.name;
    }
    add(item);
  }
  // Linker messages have no file:line before them.
  for (const l of lines) {
    if (DIAGNOSTIC.test(l)) continue;
    const found = classify(l);
    if (found && found.kind.noLine) add({ kind: found.kind.id });
  }
  // A missing & in scanf also makes the variable look unused before it has
  // a value; that note would only distract.
  const scanfLines = new Set(items.filter((i) => i.kind === 'scanf-missing-address').map((i) => i.line));
  return items.filter((i) => !(i.kind === 'uninitialized' && scanfLines.has(i.line)));
}

module.exports = { errorHelp };
