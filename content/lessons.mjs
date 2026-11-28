// Lessons (docs/lessons-plan.md): content/lessons/<lang>/<chapter>.json.
//
// Turkish is the source. Every language must have the same topics, the same
// number of cards and the same block types in the same order, so a lesson
// looks and works the same in every language. Called by generate.mjs.

import { readFileSync, readdirSync, writeFileSync, existsSync } from 'node:fs';
import { framesOf, checkMemory, boxDart, boxText } from './memory.mjs';
import { PLAYGROUND_FIELDS, checkPlayground, playgroundDart, playgroundText } from './playgrounds.mjs';

export const LESSON_LANGUAGES = ['tr', 'en', 'de'];
const NAMES = { tr: 'Türkçe', en: 'English', de: 'Deutsch' };

/** Block types built so far, and the fields each one needs. */
const BLOCK_FIELDS = {
  text: ['text'],
  code: ['code'],
  runnable: ['code'],
  challenge: ['goal', 'code', 'expectedOutput'],
  predict: ['code', 'output'],
  quiz: ['question', 'options'],
  fillGap: ['code', 'answers'],
  spotBug: ['code', 'bugLine', 'explanation'],
  reflect: ['prompt'],
  simpler: ['text'],
  trace: ['code', 'steps'],
  parsons: ['lines'],
  ...PLAYGROUND_FIELDS,
};

const BLANK = '___';
// Line by line, like the app's output comparison: spaces inside a line are
// collapsed, but a line break still counts.
const norm = (s) => String(s).replace(/\r/g, '').split('\n').map((l) => l.replace(/\s+/g, ' ').trim()).join('\n').trim();

/** Checks inside one block that the field list can't express. */
export function checkBlockDetails(where, b, errors) {
  switch (b.type) {
    case 'predict':
      if (b.options) {
        if (!Array.isArray(b.options) || b.options.length < 2) errors.push(`${where}: predict needs 2+ options or none`);
        else if (b.options.filter((o) => norm(o) === norm(b.output)).length !== 1) {
          errors.push(`${where}: exactly one predict option must match the output`);
        }
      }
      if (/[^\x00-\x7F]/.test(b.output)) errors.push(`${where}: predict output must be ASCII`);
      break;
    case 'quiz':
      if (!Array.isArray(b.options) || b.options.length < 2) errors.push(`${where}: quiz needs 2+ options`);
      else {
        b.options.forEach((o, k) => { if (!o.text || !o.why) errors.push(`${where}: quiz option ${k + 1} needs text and why`); });
        if (!b.options.some((o) => o.correct === true)) errors.push(`${where}: quiz needs a correct option`);
      }
      break;
    case 'fillGap': {
      const blanks = b.code.split(BLANK).length - 1;
      if (blanks < 1) errors.push(`${where}: fillGap code has no ${BLANK}`);
      if (!Array.isArray(b.answers) || b.answers.length !== blanks
          || b.answers.some((a) => !Array.isArray(a) || a.length === 0 || a.some((x) => !x))) {
        errors.push(`${where}: fillGap needs one non-empty answer list per blank (${blanks})`);
      }
      break;
    }
    case 'trace': {
      const lines = b.code.split('\n').length;
      if (!Array.isArray(b.steps) || b.steps.length < 2) { errors.push(`${where}: trace needs 2+ steps`); break; }
      b.steps.forEach((st, k) => {
        if (!Number.isInteger(st.line) || st.line < 1 || st.line > lines) errors.push(`${where}: trace step ${k + 1} line out of range`);
        for (const f of framesOf(st)) {
          if (!f.fn) errors.push(`${where}: trace step ${k + 1} frame without a function name`);
          for (const v of Object.values(f.vars || {})) if (typeof v !== 'string') errors.push(`${where}: trace step ${k + 1} values must be strings`);
        }
        if (st.out !== undefined && typeof st.out !== 'string') errors.push(`${where}: trace step ${k + 1} out must be a string`);
        checkMemory(`${where}: trace step ${k + 1}`, st, errors);
        if (st.files !== undefined && (typeof st.files !== 'object' || Array.isArray(st.files)
            || Object.values(st.files).some((v) => typeof v !== 'string'))) {
          errors.push(`${where}: trace step ${k + 1} files must map file names to their text`);
        }
      });
      break;
    }
    case 'parsons': {
      const ok = (a) => Array.isArray(a) && a.every((x) => typeof x === 'string' && x.trim());
      if (!ok(b.lines) || b.lines.length < 3) errors.push(`${where}: parsons needs 3+ non-empty lines`);
      if (b.distractors !== undefined && !ok(b.distractors)) errors.push(`${where}: parsons distractors must be non-empty lines`);
      const trimmed = new Set((b.lines || []).map((x) => String(x).trim()));
      for (const d of b.distractors || []) if (trimmed.has(String(d).trim())) errors.push(`${where}: distractor "${d}" is also a real line`);
      for (const x of b.lines || []) if (/^ */.exec(x)[0].length % 4) errors.push(`${where}: parsons indents by 4 spaces ("${x}")`);
      if (b.indent !== undefined && typeof b.indent !== 'boolean') errors.push(`${where}: parsons indent must be true or false`);
      break;
    }
    case 'printfBench': case 'loopSlider': case 'ifFlow': case 'precedence': case 'structLayout':
      checkPlayground(where, b, errors);
      break;
    case 'spotBug': {
      const lines = b.code.split('\n').length;
      if (!Number.isInteger(b.bugLine) || b.bugLine < 1 || b.bugLine > lines) errors.push(`${where}: bugLine out of range`);
      for (const k of Object.keys(b.lineHints || {})) {
        const n = Number(k);
        if (!Number.isInteger(n) || n < 1 || n > lines || n === b.bugLine) errors.push(`${where}: lineHints key ${k} is not another line`);
      }
      break;
    }
  }
}

/** What must match across languages inside a block (beyond its type). */
function blockShape(b) {
  switch (b.type) {
    case 'quiz': return `quiz:${b.options?.length}:${(b.options || []).map((o) => (o.correct ? 1 : 0)).join('')}`;
    case 'predict': return `predict:${b.options ? b.options.length : 'typed'}`;
    case 'fillGap': return `fillGap:${b.answers?.length}`;
    case 'spotBug': return `spotBug:${b.bugLine}:${b.code.split('\n').length}`;
    case 'trace': return `trace:${(b.steps || []).map((st) => st.line).join('.')}`;
    default: return b.type;
  }
}

function readLessons(lang) {
  const dir = `content/lessons/${lang}`;
  const topics = {};
  if (!existsSync(dir)) return topics;
  for (const file of readdirSync(dir).filter((f) => f.endsWith('.json')).sort()) {
    const data = JSON.parse(readFileSync(`${dir}/${file}`, 'utf8'));
    for (const [id, lesson] of Object.entries(data.topics || {})) {
      if (topics[id]) throw new Error(`${dir}/${file}: topic ${id} appears twice`);
      topics[id] = lesson;
    }
  }
  return topics;
}

function checkLesson(lang, id, lesson, errors) {
  if (!Array.isArray(lesson.cards) || lesson.cards.length === 0) {
    errors.push(`${lang} ${id}: no cards`);
    return;
  }
  lesson.cards.forEach((card, c) => {
    if (!card.title) errors.push(`${lang} ${id} card ${c + 1}: no title`);
    if (!Array.isArray(card.blocks) || card.blocks.length === 0) errors.push(`${lang} ${id} card ${c + 1}: no blocks`);
    (card.blocks || []).forEach((b, i) => {
      const fields = BLOCK_FIELDS[b.type];
      if (!fields) errors.push(`${lang} ${id} card ${c + 1} block ${i + 1}: unknown type "${b.type}"`);
      else for (const f of fields) if (!b[f]) errors.push(`${lang} ${id} card ${c + 1} block ${i + 1}: missing ${f}`);
      if (b.type === 'challenge' && b.expectedOutput && /[^\x00-\x7F]/.test(b.expectedOutput)) {
        errors.push(`${lang} ${id} card ${c + 1} block ${i + 1}: expected output must be ASCII`);
      }
      if (fields && fields.every((f) => b[f] !== undefined && b[f] !== '')) checkBlockDetails(`${lang} ${id} card ${c + 1} block ${i + 1}`, b, errors);
    });
  });
}

const shape = (lesson) => lesson.cards.map((c) => (c.blocks || []).map(blockShape).join(','));

/** Reads and checks every language; returns { tr, en, de } or exits with a list of problems. */
export function loadLessons(topicIds, problemIds = []) {
  const all = Object.fromEntries(LESSON_LANGUAGES.map((l) => [l, readLessons(l)]));
  const errors = [];
  // Links to problems live in the Turkish source only (they're the same in
  // every language): which problems a lesson practises, and which card a
  // problem's "refresher" opens.
  for (const [id, lesson] of Object.entries(all.tr)) {
    for (const p of lesson.practice || []) if (!problemIds.includes(p)) errors.push(`tr ${id}: practice problem ${p} doesn't exist`);
    lesson.cards.forEach((card, c) => {
      for (const p of card.refreshes || []) if (!problemIds.includes(p)) errors.push(`tr ${id} card ${c + 1}: refreshes problem ${p} doesn't exist`);
    });
  }
  for (const lang of LESSON_LANGUAGES) {
    for (const [id, lesson] of Object.entries(all[lang])) {
      if (!topicIds.includes(id)) errors.push(`${lang}: unknown topic id ${id}`);
      checkLesson(lang, id, lesson, errors);
    }
  }
  for (const [id, lesson] of Object.entries(all.tr)) {
    for (const lang of LESSON_LANGUAGES.slice(1)) {
      const other = all[lang][id];
      // A Turkish draft waiting for review is translated afterwards (plan,
      // Phase 3); until then English and German simply don't show it.
      if (!other && lesson.pendingTranslation) continue;
      if (!other) { errors.push(`${lang}: lesson ${id} is missing`); continue; }
      if (other.cards?.length !== lesson.cards.length) {
        errors.push(`${lang} ${id}: ${other.cards?.length ?? 0} cards, Turkish has ${lesson.cards.length}`);
        continue;
      }
      const a = shape(lesson), b = shape(other);
      a.forEach((s, i) => { if (s !== b[i]) errors.push(`${lang} ${id} card ${i + 1}: blocks [${b[i]}], Turkish has [${s}]`); });
    }
  }
  for (const lang of LESSON_LANGUAGES.slice(1)) {
    for (const id of Object.keys(all[lang])) if (!all.tr[id]) errors.push(`${lang}: lesson ${id} has no Turkish source`);
  }
  if (errors.length) {
    console.error(`Lessons are incomplete:\n  - ${errors.join('\n  - ')}`);
    process.exit(1);
  }
  return all;
}

const q = (s) => `'${s.replaceAll('\\', '\\\\').replaceAll("'", "\\'").replaceAll('$', '\\$').replaceAll('\n', '\\n')}'`;

export function dartBlock(b) {
  switch (b.type) {
    case 'text': return `TextBlock(${q(b.text)})`;
    case 'code': return `CodeBlock(${q(b.code)})`;
    case 'runnable': return `RunnableBlock(${q(b.code)})`;
    case 'challenge': return `ChallengeBlock(goal: ${q(b.goal)}, code: ${q(b.code)}, expectedOutput: ${q(b.expectedOutput)})`;
    case 'predict':
      return `PredictBlock(code: ${q(b.code)}, output: ${q(b.output)}${b.options ? `, options: [${b.options.map(q).join(', ')}]` : ''})`;
    case 'quiz':
      return `QuizBlock(question: ${q(b.question)}, options: [${b.options
        .map((o) => `QuizOption(text: ${q(o.text)}, correct: ${o.correct === true}, why: ${q(o.why)})`)
        .join(', ')}])`;
    case 'fillGap':
      return `FillGapBlock(code: ${q(b.code)}, answers: [${b.answers.map((a) => `[${a.map(q).join(', ')}]`).join(', ')}]${
        b.hints ? `, hints: [${b.hints.map(q).join(', ')}]` : ''})`;
    case 'reflect': return `ReflectBlock(${q(b.prompt)})`;
    case 'trace':
      return `TraceBlock(code: ${q(b.code)}, steps: [${b.steps.map((st) => `TraceStep(line: ${st.line}, frames: [${framesOf(st)
        .map((f) => `TraceFrame(fn: ${q(f.fn)}, vars: {${Object.entries(f.vars || {}).map(([k, v]) => `${q(k)}: ${q(v)}`).join(', ')}}${
          f.boxes ? `, boxes: [${f.boxes.map((x) => boxDart(x, q)).join(', ')}]` : ''})`)
        .join(', ')}]${st.heap ? `, heap: [${st.heap.map((x) => boxDart(x, q)).join(', ')}]` : ''}${
          st.files ? `, files: {${Object.entries(st.files).map(([k, v]) => `${q(k)}: ${q(v)}`).join(', ')}}` : ''}${st.out ? `, out: ${q(st.out)}` : ''}${
          st.note ? `, note: ${q(st.note)}` : ''})`).join(', ')}])`;
    case 'simpler': return `SimplerBlock(${q(b.text)})`;
    case 'parsons':
      return `ParsonsBlock(lines: [${b.lines.map(q).join(', ')}]${b.distractors ? `, distractors: [${b.distractors.map(q).join(', ')}]` : ''}${
        b.indent ? ', indent: true' : ''})`;
    case 'spotBug':
      return `SpotBugBlock(code: ${q(b.code)}, bugLine: ${b.bugLine}, explanation: ${q(b.explanation)}${
        b.lineHints ? `, lineHints: {${Object.entries(b.lineHints).map(([k, v]) => `${Number(k)}: ${q(v)}`).join(', ')}}` : ''})`;
    default: {
      const dart = playgroundDart(b, q);
      if (!dart) throw new Error(`no Dart for block type ${b.type}`);
      return dart;
    }
  }
}

/** frontend/lib/data/l10n/lessons_<lang>.dart */
export function writeLessonsDart(lang, lessons, source = lessons) {
  const name = `kLessons${lang[0].toUpperCase()}${lang.slice(1)}`;
  const lines = [
    `// GENERATED by content/generate.mjs from content/lessons/${lang}/.`,
    '// Do not edit by hand: edit the JSON and run `node content/generate.mjs`',
    '// from the repository root.',
    '',
    "import '../lessons.dart';",
    '',
    `const Map<String, Lesson> ${name} = {`,
  ];
  for (const [id, lesson] of Object.entries(lessons)) {
    const src = source[id] || lesson;
    const practice = src.practice?.length ? `practice: [${src.practice.map(q).join(', ')}], ` : '';
    lines.push(`  ${q(id)}: Lesson(${practice}cards: [`);
    lesson.cards.forEach((card, c) => {
      const refreshes = src.cards[c]?.refreshes;
      const r = refreshes?.length ? `refreshes: [${refreshes.map(q).join(', ')}], ` : '';
      lines.push(`    LessonCard(title: ${q(card.title)}, ${r}blocks: [`);
      for (const b of card.blocks) lines.push(`      ${dartBlock(b)},`);
      lines.push('    ]),');
    });
    lines.push('  ]),');
  }
  lines.push('};', '');
  writeFileSync(`frontend/lib/data/l10n/lessons_${lang}.dart`, lines.join('\n'));
}

/** backend/src/data/l10n/lessons.json: which topics have a lesson (for lesson points). */
export function writeLessonsServer(lessons) {
  const topics = Object.fromEntries(Object.entries(lessons.tr).map(([id, l]) => [id, { cards: l.cards.length }]));
  writeFileSync('backend/src/data/l10n/lessons.json', JSON.stringify({ generatedFrom: 'content/lessons/tr/', topics }, null, 2) + '\n');
}

const cell = (s) => String(s).replaceAll('|', '\\|').replaceAll('\n', '<br>');
const pre = (code) => `<pre>${cell(code.replaceAll('<', '&lt;'))}</pre>`;
function blockText(b) {
  switch (b.type) {
    case 'code': return '```c\n' + b.code + '\n```';
    case 'runnable': return '*Runnable:*\n\n```c\n' + b.code + '\n```';
    case 'challenge': return `*Challenge:* ${b.goal}\n\nExpected output: \`${b.expectedOutput.trimEnd().replaceAll('\n', '↵')}\`\n\n\`\`\`c\n${b.code}\n\`\`\``;
    case 'predict': return `*Predict:* output \`${b.output.trimEnd().replaceAll('\n', '↵')}\`${b.options ? `\n\nOptions: ${b.options.map((o) => '`' + o.replaceAll('\n', '↵') + '`').join(' · ')}` : ' (typed)'}\n\n\`\`\`c\n${b.code}\n\`\`\``;
    case 'reflect': return `*In your own words (Koda gives feedback):* ${b.prompt}`;
    case 'simpler': return `*Simpler explanation:* ${b.text}`;
    case 'parsons': return `*Put the lines in order${b.indent ? ' (indentation counts)' : ''}:*${b.distractors ? ` distractors ${b.distractors.map((d) => '`' + d.trim() + '`').join(', ')}` : ''}\n\n\`\`\`c\n${b.lines.join('\n')}\n\`\`\``;
    case 'trace': return `*Step through (${b.steps.length} steps):*\n\n${b.steps.map((st, k) => `${k + 1}. line ${st.line} — ${framesOf(st).map((f) => `${f.fn}(${[...Object.entries(f.vars || {}).map(([n, v]) => `${n}=${v}`), ...(f.boxes || []).map(boxText)].join(', ')})`).join(' › ')}${st.heap ? ` · heap: ${st.heap.map(boxText).join(', ')}` : ''}${st.files ? ` · files: ${Object.entries(st.files).map(([n, t]) => `${n}=\`${t.replaceAll('\n', '↵')}\``).join(', ')}` : ''}${st.out ? ` · prints \`${st.out.replaceAll('\n', '↵')}\`` : ''}${st.note ? ` · ${st.note}` : ''}`).join('\n')}\n\n\`\`\`c\n${b.code}\n\`\`\``;
    case 'quiz': return `*Quiz:* ${b.question}\n\n${b.options.map((o) => `- ${o.correct ? '✅' : '◻️'} ${o.text} — ${o.why}`).join('\n')}`;
    case 'fillGap': return `*Fill the gap:* answers ${b.answers.map((a) => '`' + a.join(' / ') + '`').join(', ')}${b.hints ? `\n\nHints: ${b.hints.join(' · ')}` : ''}\n\n\`\`\`c\n${b.code}\n\`\`\``;
    case 'spotBug': return `*Spot the bug:* line ${b.bugLine} — ${b.explanation}${b.lineHints ? `\n\n${Object.entries(b.lineHints).map(([k, v]) => `- line ${k}: ${v}`).join('\n')}` : ''}\n\n\`\`\`c\n${b.code}\n\`\`\``;
    default: return playgroundText(b) ?? b.text;
  }
}
function blockCell(b) {
  switch (b.type) {
    case 'code': return pre(b.code);
    case 'runnable': return '*Runnable:* ' + pre(b.code);
    case 'challenge': return `*Challenge:* ${cell(b.goal)}<br>Expected: \`${cell(b.expectedOutput.trimEnd())}\`` + pre(b.code);
    case 'predict': return `*Predict:* \`${cell(b.output.trimEnd())}\`${b.options ? `<br>Options: ${b.options.map((o) => cell(o)).join(' · ')}` : ''}` + pre(b.code);
    case 'reflect': return `*In your own words:* ${cell(b.prompt)}`;
    case 'simpler': return `*Simpler:* ${cell(b.text)}`;
    case 'parsons': return `*Put the lines in order:*${b.distractors ? ` distractors ${b.distractors.map((d) => '`' + cell(d.trim()) + '`').join(', ')}` : ''}` + pre(b.lines.join('\n'));
    case 'trace': return `*Step through:* ${b.steps.map((st, k) => `${k + 1}) ${cell(st.note || `line ${st.line}`)}`).join('<br>')}` + pre(b.code);
    case 'quiz': return `*Quiz:* ${cell(b.question)}<br>${b.options.map((o) => `${o.correct ? '✅' : '◻️'} ${cell(o.text)} — ${cell(o.why)}`).join('<br>')}`;
    case 'fillGap': return `*Fill the gap:* ${b.answers.map((a) => '`' + cell(a.join(' / ')) + '`').join(', ')}${b.hints ? `<br>Hints: ${b.hints.map(cell).join(' · ')}` : ''}` + pre(b.code);
    case 'spotBug': return `*Spot the bug:* line ${b.bugLine} — ${cell(b.explanation)}${b.lineHints ? '<br>' + Object.entries(b.lineHints).map(([k, v]) => `line ${k}: ${cell(v)}`).join('<br>') : ''}` + pre(b.code);
    default: return cell(playgroundText(b) ?? b.text);
  }
}

/** docs/translations/lessons-<lang>.md: Turkish on its own, others side by side. */
export function writeLessonsReview(lang, lessons, topicTitles) {
  const tr = lessons.tr;
  const out = [];
  if (lang === 'tr') {
    out.push(
      '# Lessons — Türkçe (review)',
      '',
      "**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)",
      '',
      'Source: `content/lessons/tr/*.json`, generated into this file by `node content/generate.mjs`. Write notes straight into this file or tell Claude; Claude carries them into the JSON.',
      '',
    );
    for (const [id, lesson] of Object.entries(tr)) {
      out.push('---', '', `## ${id} · ${topicTitles[id] ?? ''}${lesson.pendingTranslation ? ' — *draft, waiting for review; English and German follow*' : ''}`, '');
      lesson.cards.forEach((card, i) => {
        out.push(`### Kart ${i + 1}: ${card.title}`, '');
        for (const b of card.blocks) out.push(blockText(b), '');
      });
    }
  } else {
    out.push(
      `# Lessons — Türkçe ↔ ${NAMES[lang]} (review)`,
      '',
      "**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)",
      '',
      `Source: \`content/lessons/${lang}/*.json\`, generated into this file by \`node content/generate.mjs\`.`,
      '',
    );
    for (const [id, lesson] of Object.entries(tr)) {
      const other = lessons[lang][id];
      if (!other) continue; // translation pending
      out.push('---', '', `## ${id} · ${topicTitles[id] ?? ''}`, '');
      lesson.cards.forEach((card, i) => {
        const o = other.cards[i];
        out.push(`### ${i + 1}. ${card.title} → ${o.title}`, '', `| Türkçe | ${NAMES[lang]} |`, '|---|---|');
        card.blocks.forEach((b, j) => out.push(`| ${blockCell(b)} | ${blockCell(o.blocks[j])} |`));
        out.push('');
      });
    }
  }
  const cards = Object.values(tr).reduce((n, l) => n + l.cards.length, 0);
  out.push('---', '', `**Total:** ${Object.keys(tr).length} lessons, ${cards} cards.`, '');
  writeFileSync(`docs/translations/lessons-${lang}.md`, out.join('\n'));
}
