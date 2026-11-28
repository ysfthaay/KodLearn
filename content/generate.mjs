// Builds everything that comes from the course translations (docs/i18n-plan.md,
// Phase 2):
//
//   content/<lang>.json                     ← the translations (edit these)
//   → frontend/lib/data/l10n/content_<lang>.dart   (titles, topics, steps for the app)
//   → docs/translations/content-<lang>.md         (Turkish and translation side by side)
//   → backend/src/data/l10n/<lang>.json           (task, expected output, concepts for the server)
//
//   content/lessons/<lang>/*.json           ← lessons (see lessons.mjs)
//   → frontend/lib/data/l10n/lessons_<lang>.dart, backend/src/data/l10n/lessons.json,
//     docs/translations/lessons-<lang>.md
//
// Turkish stays where it was: backend/src/data/problems.js, the frontend's
// problems.dart and course_content.dart, and docs/problem-steps.md.
// The script also checks that every language has every chapter, topic,
// problem and step, and stops with a list of what's missing.
//
// Run from the repository root:  node content/generate.mjs

import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { createRequire } from 'node:module';
import { LESSON_LANGUAGES, loadLessons, writeLessonsDart, writeLessonsServer, writeLessonsReview } from './lessons.mjs';
import { loadErrorHelp, writeErrorHelp } from './errors.mjs';
import { loadPractice, writePractice } from './practice.mjs';
import { GLOSSARY_LANGUAGES, loadGlossary, checkGlossaryLinks, writeGlossaryDart, writeGlossaryReview } from './glossary.mjs';

const require = createRequire(import.meta.url);
const LANGUAGES = { en: 'English', de: 'Deutsch' };

// ── Turkish source ──────────────────────────────────────────────────────────

const { PROBLEMS } = require('../backend/src/data/problems.js');

function dartString(raw) {
  const q = raw[0];
  return raw.slice(1, -1).replaceAll(`\\${q}`, q).replaceAll('\\\\', '\\').replaceAll('\\$', '$');
}
const STR = String.raw`('(?:[^'\\]|\\.)*'|"(?:[^"\\]|\\.)*")`;

function turkishSummaries() {
  const src = readFileSync('frontend/lib/data/problems.dart', 'utf8');
  const out = {};
  const re = new RegExp(String.raw`CourseProblem\(id: '(\d+)',.*?summary: ${STR}\)`, 'g');
  for (const m of src.matchAll(re)) out[m[1]] = dartString(m[2]);
  return out;
}

function turkishCourse() {
  const src = readFileSync('frontend/lib/data/course_content.dart', 'utf8');
  const chapters = [...src.matchAll(new RegExp(String.raw`CourseChapter\(\s*title: ${STR}`, 'g'))].map((m) => dartString(m[1]));
  const topics = {};
  for (const m of src.matchAll(new RegExp(String.raw`CourseTopic\(id: '([\w-]+)', title: ${STR}\)`, 'g'))) {
    topics[m[1]] = dartString(m[2]);
  }
  return { chapters, topics };
}

function turkishSteps() {
  const src = readFileSync('docs/problem-steps.md', 'utf8');
  const steps = {};
  let current = null;
  for (const line of src.split('\n')) {
    const h = line.match(/^\*\*(\d+) · .+?\*\* \(/);
    if (h) { current = h[1]; steps[current] = []; continue; }
    const s = line.match(/^\d+\. (.+)$/);
    if (current && s) steps[current].push(s[1].trim());
    else if (line.startsWith('#') || line.startsWith('---')) current = null;
  }
  return steps;
}

const tr = {
  summaries: turkishSummaries(),
  ...turkishCourse(),
  steps: turkishSteps(),
};

// ── Checks ──────────────────────────────────────────────────────────────────

function check(code, t) {
  const missing = [];
  if (t.chapters?.length !== tr.chapters.length) missing.push(`chapters: ${t.chapters?.length ?? 0}/${tr.chapters.length}`);
  for (const id of Object.keys(tr.topics)) if (!t.topics?.[id]) missing.push(`topic ${id}`);
  for (const p of PROBLEMS) {
    if (!t.problemTopics?.[p.topic]) missing.push(`problem topic "${p.topic}"`);
    const x = t.problems?.[p.id];
    if (!x) { missing.push(`problem ${p.id}`); continue; }
    for (const f of ['title', 'summary', 'description']) if (!x[f]) missing.push(`problem ${p.id}.${f}`);
    if (!x.concepts?.length) missing.push(`problem ${p.id}.concepts`);
    if (!x.steps || x.steps.length !== tr.steps[p.id].length) {
      missing.push(`problem ${p.id}.steps: ${x.steps?.length ?? 0}/${tr.steps[p.id].length}`);
    }
    // Decision 5: expected output words stay ASCII, so terminals never matter.
    if (x.expectedOutput && /[^\x00-\x7F]/.test(x.expectedOutput)) missing.push(`problem ${p.id}.expectedOutput is not ASCII`);
    // A translated output word must also appear in the description, or the
    // learner can't know what to print.
    if (x.expectedOutput) {
      const firstLine = x.expectedOutput.split('\n')[0].trim();
      const word = firstLine.split(':')[0];
      if (!x.description.includes(word)) missing.push(`problem ${p.id}: description doesn't mention "${word}"`);
    }
  }
  if ([...new Set([...missing])].length) {
    console.error(`content/${code}.json is incomplete:\n  - ${missing.join('\n  - ')}`);
    process.exit(1);
  }
}

// ── Dart ────────────────────────────────────────────────────────────────────

const q = (s) => `'${s.replaceAll('\\', '\\\\').replaceAll("'", "\\'").replaceAll('$', '\\$').replaceAll('\n', '\\n')}'`;

function dart(code, t) {
  const name = `kContent${code[0].toUpperCase()}${code.slice(1)}`;
  const lines = [
    '// GENERATED by content/generate.mjs from content/' + code + '.json.',
    '// Do not edit by hand: edit the JSON and run `node content/generate.mjs`',
    '// from the repository root.',
    '',
    "import '../content_translation.dart';",
    '',
    `/// ${LANGUAGES[code]} course content: overlays the Turkish source by id.`,
    `const ${name} = ContentTranslation(`,
    '  chapters: [',
    ...t.chapters.map((c) => `    ${q(c)},`),
    '  ],',
    '  topics: {',
    ...Object.entries(t.topics).map(([k, v]) => `    ${q(k)}: ${q(v)},`),
    '  },',
    '  problemTopics: {',
    ...Object.entries(t.problemTopics).map(([k, v]) => `    ${q(k)}: ${q(v)},`),
    '  },',
    '  problems: {',
    ...PROBLEMS.map((p) => `    ${q(p.id)}: ProblemTranslation(title: ${q(t.problems[p.id].title)}, summary: ${q(t.problems[p.id].summary)}),`),
    '  },',
    '  steps: {',
    ...PROBLEMS.flatMap((p) => [`    ${q(p.id)}: [`, ...t.problems[p.id].steps.map((s) => `      ${q(s)},`), '    ],']),
    '  },',
    ');',
    '',
  ];
  return lines.join('\n');
}

// ── Review document ─────────────────────────────────────────────────────────

const cell = (s) => String(s).replaceAll('|', '\\|').replaceAll('\n', '↵ ');
const code = (s) => '`' + s.replace(/\n$/, '').replaceAll('\n', '↵') + '`';

function review(lang, t) {
  const L = LANGUAGES[lang];
  const out = [
    `# Course content — Türkçe ↔ ${L} (review)`,
    '',
    '**Status:** draft by Claude, waiting for Yusuf\'s review · **Plan:** `docs/i18n-plan.md`, Phase 2 (decision 3)',
    '',
    '## How to review',
    '',
    `Read the ${L} column next to the Turkish. Write corrections or notes straight into this file (any format, e.g. **NOTE:** under a row) or tell Claude in chat. The source is \`content/${lang}.json\`; this file is generated from it by \`node content/generate.mjs\`, so Claude carries your notes into the JSON and regenerates.`,
    '',
    '**How the draft was written:**',
    '- Same rules as the Turkish steps: one job per step, says *what* to do and which C feature to use, never gives the solution, plain sentences.',
    '- Output words follow the language (decision 5) and stay ASCII: German writes `Uebung`, not `Übung`, because it is program output.',
    '- Function, struct and file names are translated where they are only suggestions (`factorial`, `Student`, `result.txt`). `veri.txt` stays: the runner creates that file.',
    '- `KodLearn`, `FizzBuzz`, `Bench Press` and C keywords are not translated.',
    '- Starter code: a problem the learner hasn\'t touched opens with its steps as numbered comments in the learner\'s language (no solution), so reviewing the steps also reviews the templates.',
    '',
    '---',
    '',
    '## Chapters',
    '',
    `| # | Türkçe | ${L} |`,
    '|---|---|---|',
    ...tr.chapters.map((c, i) => `| ${i + 1} | ${cell(c)} | ${cell(t.chapters[i])} |`),
    '',
    '## Topics',
    '',
    `| Id | Türkçe | ${L} |`,
    '|---|---|---|',
    ...Object.entries(tr.topics).map(([id, title]) => `| ${id} | ${cell(title)} | ${cell(t.topics[id])} |`),
    '',
    '## Problem topics',
    '',
    `| Türkçe | ${L} |`,
    '|---|---|',
    ...Object.entries(t.problemTopics).map(([k, v]) => `| ${cell(k)} | ${cell(v)} |`),
    '',
    '---',
  ];
  let chapter = -1;
  for (const p of PROBLEMS) {
    const x = t.problems[p.id];
    if (p.chapter !== chapter) {
      chapter = p.chapter;
      out.push('', `## ${t.chapters[chapter]}`);
    }
    out.push(
      '',
      `### ${p.id} · ${x.title} (${p.difficulty})`,
      '',
      `| | Türkçe | ${L} |`,
      '|---|---|---|',
      `| Title | ${cell(p.title)} | ${cell(x.title)} |`,
      `| Summary | ${cell(tr.summaries[p.id])} | ${cell(x.summary)} |`,
      `| Task | ${cell(p.description)} | ${cell(x.description)} |`,
      `| Expected output | ${code(p.expectedOutput)} | ${code(x.expectedOutput ?? p.expectedOutput)}${x.expectedOutput ? '' : ' (same)'} |`,
      `| Concepts (for Koda) | ${cell(p.concepts.join(', '))} | ${cell(x.concepts.join(', '))} |`,
      ...tr.steps[p.id].map((s, i) => `| Step ${i + 1} | ${cell(s)} | ${cell(x.steps[i])} |`),
    );
  }
  const total = PROBLEMS.reduce((n, p) => n + t.problems[p.id].steps.length, 0);
  out.push('', '---', '', `**Total:** ${PROBLEMS.length} problems, ${total} steps, ${t.chapters.length} chapters, ${Object.keys(t.topics).length} topics.`, '');
  return out.join('\n');
}

// ── Run ─────────────────────────────────────────────────────────────────────

mkdirSync('frontend/lib/data/l10n', { recursive: true });
mkdirSync('backend/src/data/l10n', { recursive: true });
mkdirSync('docs/translations', { recursive: true });
for (const lang of Object.keys(LANGUAGES)) {
  const t = JSON.parse(readFileSync(`content/${lang}.json`, 'utf8'));
  check(lang, t);
  writeFileSync(`frontend/lib/data/l10n/content_${lang}.dart`, dart(lang, t));
  writeFileSync(`docs/translations/content-${lang}.md`, review(lang, t));
  // The server's copy: only what grading and Koda need, so the backend can be
  // deployed on its own.
  const server = Object.fromEntries(PROBLEMS.map((p) => {
    const { title, description, expectedOutput, concepts } = t.problems[p.id];
    return [p.id, { title, description, ...(expectedOutput ? { expectedOutput } : {}), concepts }];
  }));
  writeFileSync(`backend/src/data/l10n/${lang}.json`, JSON.stringify({ language: lang, generatedFrom: `content/${lang}.json`, problems: server }, null, 2) + '\n');
  console.log(`${lang}: ok`);
}

// ── Lessons ─────────────────────────────────────────────────────────────────
const lessons = loadLessons(Object.keys(tr.topics), PROBLEMS.map((p) => p.id));
for (const lang of LESSON_LANGUAGES) {
  writeLessonsDart(lang, lessons[lang], lessons.tr);
  writeLessonsReview(lang, lessons, tr.topics);
}
writeLessonsServer(lessons);

// ── Glossary ────────────────────────────────────────────────────────────────
const glossary = loadGlossary();
checkGlossaryLinks(lessons, glossary);
for (const lang of GLOSSARY_LANGUAGES) writeGlossaryDart(lang, glossary[lang]);
writeGlossaryReview(glossary);
console.log(`glossary: ok (${Object.keys(glossary.tr).length})`);
console.log(`lessons: ok (${Object.keys(lessons.tr).length})`);

// ── Compiler error help ─────────────────────────────────────────────────────
writeErrorHelp(loadErrorHelp(lessons));
console.log('error help: ok');

// ── Verified practice (next steps, Phase 4) ─────────────────────────────────
const practice = loadPractice(lessons);
writePractice(practice, lessons);
console.log(`practice: ok (${Object.values(practice).reduce((n, p) => n + Object.values(p).reduce((m, v) => m + v.length, 0), 0)} variations)`);
