// Compiler error help (docs/next-steps-plan.md, Phase 1).
//
// Each kind matches gcc's and clang's message for one common beginner
// mistake and links the lesson card that teaches the fix. The texts are in
// content/errors/<lang>.json; this file holds what's the same in every
// language. The generator checks both and writes:
//   → backend/src/data/error-help.json            (patterns, for the server)
//   → frontend/lib/data/l10n/error_help_<lang>.dart (texts and cards, for the app)
//   → docs/translations/errors.md                   (all three languages, for review)
//
// Patterns are regular expressions on one diagnostic's message, after the
// server has turned typographic quotes (‘ ’) into ' . A named group `name`
// is shown in the text as {name}. The server tries kinds in this order.
//   card:     "<topicId>#<card index>", the card that teaches the fix
//   prevLine: the mistake is usually at the end of the line before the
//             reported token (a missing `;`); the server moves the line back
//   noLine:   the reported line isn't useful (end of file, linker)

import { readFileSync, writeFileSync } from 'node:fs';

export const ERROR_LANGUAGES = ['tr', 'en', 'de'];

export const ERROR_KINDS = {
  'struct-semicolon': {
    card: 'ch6-t1#5',
    prevLine: true,
    patterns: ["expected ';' after (struct|union)", "expected ';', identifier or '\\(' before"],
  },
  'missing-semicolon': {
    card: 'ch1-t1#7',
    prevLine: true,
    patterns: ["expected ';' (before|after expression|at end of declaration|after)", "expected ',' or ';' before"],
  },
  'unterminated-string': {
    card: 'ch1-t1#3',
    patterns: ['missing terminating .{1,3} character'],
  },
  'missing-brace': {
    card: 'ch1-t1#3',
    noLine: true,
    patterns: ['expected declaration or statement at end of input', "^expected '\\}'$"],
  },
  'undeclared': {
    card: 'ch1-t3#0',
    patterns: ["'(?<name>[^']+)' undeclared", "use of undeclared identifier '(?<name>[^']+)'"],
  },
  // One kind on the server's side; it becomes missing-include when the name
  // is a standard library function (LIBRARY_HEADERS), else unknown-function.
  'missing-include': {
    card: 'ch1-t1#3',
    patterns: ["implicit declaration of function '(?<name>[^']+)'", "call to undeclared (library )?function '(?<name>[^']+)'"],
  },
  'unknown-function': {
    card: 'ch3-t2#1',
    patterns: [],
  },
  'keyword-as-name': {
    card: 'ch1-t2#5',
    patterns: ['two or more data types in declaration specifiers', "cannot combine with previous '[^']+' declaration specifier"],
  },
  'const-assign': {
    card: 'ch1-t3#6',
    patterns: ['assignment of read-only (variable|location)', 'with const-qualified type', 'read-only variable is not assignable'],
  },
  'array-assign': {
    card: 'ch4-t4#0',
    patterns: ['assignment to expression with array type', "array type '[^']+' is not assignable"],
  },
  'argument-count': {
    card: 'ch3-t2#0',
    patterns: ['too (few|many) arguments to function'],
  },
  'int-to-pointer': {
    card: 'ch5-t1#6',
    patterns: ['makes pointer from integer without a cast', 'incompatible integer to pointer conversion'],
  },
  // Also one kind on the server's side: scanf-missing-address when the
  // expected type is a pointer and the line calls scanf, else format-mismatch.
  'format-mismatch': {
    card: 'ch1-t4#5',
    patterns: ["format '[^']*' expects argument of type '(?<type>[^']+)'", "format specifies type '(?<type>[^']+)'"],
  },
  'scanf-missing-address': {
    card: 'ch1-t5#4',
    patterns: [],
  },
  'assign-in-condition': {
    card: 'ch1-t6#4',
    patterns: ['suggest parentheses around assignment used as truth value', 'using the result of an assignment as a condition'],
  },
  'uninitialized': {
    card: 'ch1-t3#7',
    patterns: ["'(?<name>[^']+)' (is|may be) used uninitialized", "variable '(?<name>[^']+)' is uninitialized when used here"],
  },
  'missing-return': {
    card: 'ch3-t1#2',
    patterns: ['control reaches end of non-void function', 'non-void function does not return a value'],
  },
  // From the linker, so there's no file:line:col before it.
  'no-main': {
    card: 'ch1-t1#3',
    noLine: true,
    patterns: ["undefined reference to .main'", '"_main", referenced from'],
  },
};

/** Where common library functions live, for missing-include's {header}. */
export const LIBRARY_HEADERS = {
  'stdio.h': ['printf', 'scanf', 'puts', 'putchar', 'getchar', 'gets', 'fgets', 'fopen', 'fclose', 'fprintf', 'fscanf', 'fputs', 'sprintf', 'snprintf', 'sscanf', 'fread', 'fwrite', 'perror'],
  'stdlib.h': ['malloc', 'calloc', 'realloc', 'free', 'exit', 'abs', 'rand', 'srand', 'atoi', 'atof', 'qsort'],
  'string.h': ['strlen', 'strcpy', 'strncpy', 'strcmp', 'strncmp', 'strcat', 'strncat', 'strchr', 'strstr', 'memset', 'memcpy'],
  'math.h': ['sqrt', 'pow', 'fabs', 'floor', 'ceil', 'round', 'sin', 'cos', 'tan', 'log', 'exp'],
  'ctype.h': ['toupper', 'tolower', 'isdigit', 'isalpha', 'isspace', 'isupper', 'islower', 'isalnum'],
};

const PLACEHOLDER = /\{(\w+)\}/g;
const ALLOWED = { 'missing-include': ['name', 'header'], 'unknown-function': ['name'], undeclared: ['name'], uninitialized: ['name'] };

/** Reads and checks the texts; exits with a list of problems. */
export function loadErrorHelp(lessons) {
  const texts = Object.fromEntries(ERROR_LANGUAGES.map((l) => [l, JSON.parse(readFileSync(`content/errors/${l}.json`, 'utf8')).kinds]));
  const errors = [];
  for (const [id, kind] of Object.entries(ERROR_KINDS)) {
    const [topic, card] = kind.card.split('#');
    for (const lang of ERROR_LANGUAGES) {
      const lesson = lessons[lang][topic];
      if (!lesson || !lesson.cards[Number(card)]) errors.push(`error kind ${id}: card ${kind.card} doesn't exist in ${lang}`);
      const t = texts[lang][id];
      if (!t || !t.title || !t.text) {
        errors.push(`error kind ${id}: no ${lang} title and text`);
        continue;
      }
      for (const m of `${t.title} ${t.text}`.matchAll(PLACEHOLDER)) {
        if (!(ALLOWED[id] || []).includes(m[1])) errors.push(`error kind ${id} (${lang}): unknown placeholder {${m[1]}}`);
      }
    }
    for (const p of kind.patterns) {
      try { new RegExp(p); } catch (e) { errors.push(`error kind ${id}: bad pattern ${p}: ${e.message}`); }
    }
  }
  for (const lang of ERROR_LANGUAGES) {
    for (const id of Object.keys(texts[lang])) if (!ERROR_KINDS[id]) errors.push(`${lang}: text for unknown error kind ${id}`);
  }
  if (errors.length) {
    console.error(`Error help is incomplete:\n  - ${errors.join('\n  - ')}`);
    process.exit(1);
  }
  return texts;
}

const q = (s) => `'${s.replaceAll('\\', '\\\\').replaceAll("'", "\\'").replaceAll('$', '\\$').replaceAll('\n', '\\n')}'`;

export function writeErrorHelp(texts) {
  const server = {
    generatedFrom: 'content/errors.mjs',
    kinds: Object.entries(ERROR_KINDS).map(([id, k]) => ({ id, patterns: k.patterns, ...(k.prevLine ? { prevLine: true } : {}), ...(k.noLine ? { noLine: true } : {}) })),
    headers: LIBRARY_HEADERS,
  };
  writeFileSync('backend/src/data/error-help.json', JSON.stringify(server, null, 2) + '\n');

  for (const lang of ERROR_LANGUAGES) {
    const name = `kErrorHelp${lang[0].toUpperCase()}${lang.slice(1)}`;
    writeFileSync(`frontend/lib/data/l10n/error_help_${lang}.dart`, [
      `// GENERATED by content/generate.mjs from content/errors/${lang}.json and content/errors.mjs.`,
      '// Do not edit by hand: edit those files and run `node content/generate.mjs`.',
      '',
      "import '../error_help.dart';",
      '',
      `const Map<String, ErrorHelpText> ${name} = {`,
      ...Object.entries(ERROR_KINDS).map(([id, k]) => {
        const [topic, card] = k.card.split('#');
        const t = texts[lang][id];
        return `  ${q(id)}: ErrorHelpText(title: ${q(t.title)}, text: ${q(t.text)}, topicId: ${q(topic)}, card: ${card}),`;
      }),
      '};',
      '',
    ].join('\n'));
  }

  const cell = (s) => s.replaceAll('|', '\\|').replaceAll('\n', ' ');
  writeFileSync('docs/translations/errors.md', [
    '# Compiler error help — Türkçe · English · Deutsch (review)',
    '',
    "**Status:** draft by Claude, waiting for Yusuf's review · Sources: `content/errors.mjs` (patterns, cards) and `content/errors/<lang>.json` (texts)",
    '',
    'Shown under a compile error or warning, with a link to the card. `{name}` is the name from the message; `{header}` the header a library function needs.',
    '',
    '| Kind | Card | Türkçe | English | Deutsch |',
    '|---|---|---|---|---|',
    ...Object.entries(ERROR_KINDS).map(([id, k]) => `| ${id} | ${k.card} | ${ERROR_LANGUAGES.map((l) => `**${cell(texts[l][id].title)}** ${cell(texts[l][id].text)}`).join(' | ')} |`),
    '',
  ].join('\n'));
}
