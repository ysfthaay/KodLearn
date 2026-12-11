// The request to Gemini for practice variations (docs/next-steps-plan.md,
// Phase 4). Pure, so it's tested; scripts/generate-practice.js sends it.

const LANGUAGE_NAMES = { tr: 'Turkish', en: 'English', de: 'German' };

const SHAPES = {
  predict: `{"type": "predict", "code": "<the program>", "output": "<exactly what it prints, newlines as \\n>", "options": ["<3 answers>", "<exactly one equal to output>", "<the others typical beginner mistakes>"]}`,
  fillGap: `{"type": "fillGap", "code": "<the program with 1 or 2 gaps written as ___>", "answers": [["<accepted answers for gap 1>"], ["<gap 2, if any>"]], "hints": ["<one hint per gap>"]}`,
  spotBug: `{"type": "spotBug", "code": "<the program with exactly one bug>", "bugLine": <1-based line of the bug>, "fixLine": <the line the fix replaces: bugLine, or another line when the fix belongs there (like dropping a const from the declaration)>, "fix": "<line fixLine, corrected, without indentation, including any { or } it has; several lines joined with \\n if the fix adds one (like a missing p++; or a base case)>", "explanation": "<what's wrong and how to fix it>", "lineHints": [{"line": <another line number>, "hint": "<why that line is fine>"}]}`,
};
/** A prediction the learner types (the lesson's has no options). */
const TYPED_PREDICT = `{"type": "predict", "code": "<the program>", "output": "<exactly what it prints, newlines as \\n>"}`;

const readsInput = (code) => /\b(scanf|getchar|gets)\s*\(|\bstdin\b/.test(String(code));
const typed = (block) => block.type === 'predict' && !Array.isArray(block.options);

/**
 * @param {object} card   the lesson card ({title, blocks})
 * @param {object} block  the exercise to vary
 * @param {string} lang   tr | en | de
 * @param {number} count  how many to ask for
 */
function practicePrompt(card, block, lang, count) {
  const language = LANGUAGE_NAMES[lang] || 'Turkish';
  const context = card.blocks.filter((b) => b.type === 'text').map((b) => b.text).join('\n\n');
  const example = { ...block };
  return [
    `You write extra practice for a C lesson for complete beginners. The lesson card is "${card.title}":`,
    '',
    context,
    '',
    'Its exercise is:',
    JSON.stringify(example, null, 2),
    '',
    `Write ${count} NEW exercises of the same type ("${block.type}") that practise the same idea with different code: other values, other names, another everyday situation. Same difficulty as the example; don't add ideas the card hasn't taught.`,
    '',
    'Rules:',
    '- Each "code" is a complete C program: #include lines and int main(). At most 20 lines, 4-space indentation.',
    block.type !== 'predict' && readsInput(block.code)
      ? '- The program may read input with scanf like the example; it must also work when the learner types 5 for every value.'
      : '- No keyboard input: no scanf, getchar, gets or stdin.',
    ...(block.type === 'spotBug'
      ? [
          '- Replacing line fixLine with fix alone must make the program correct; the bug must not repeat on other lines.',
          '- "fix" is never the bug line unchanged. When the bug line is right but something else is missing, say so in fix:',
          '  - a `const` that is assigned later: fixLine is the declaration, fix is the declaration without `const`;',
          '  - a missing check (a `NULL` from `fopen` or `malloc`, a base case): fix is the check and then the bug line, joined with \\n, e.g. "if (f == NULL) {\\nreturn 1;\\n}\\nfgets(s, 50, f);".',
        ]
      : []),
    `- Text the program prints uses only plain ASCII letters (no letters like ç ğ ı ö ş ü ä ß).`,
    `- Variable and function names are ${language} words written in plain ASCII letters.`,
    `- Hints, explanations and line hints are in ${language}: short, friendly, speaking to the learner as "you". Put code in \`backticks\`; no other formatting.`,
    '- A fill-the-gap hint is a clue, never the answer: it must not contain any accepted answer. List every answer that is equally right (for example both `float` and `double`).',
    '- Be exact: the compiler will run every program and drop any exercise whose answer is wrong.',
    '- Explanations must fit the new code exactly (its values and what it really does), not the example.',
    '',
    `Answer with a JSON array of ${count} objects of this shape:`,
    typed(block) ? TYPED_PREDICT : SHAPES[block.type],
  ].join('\n');
}

/**
 * The JSON shape Gemini must answer in (responseSchema), so the reply is
 * always parseable. Built from the SDK's SchemaType.
 */
function practiceSchema(type, T, { typedAnswer = false } = {}) {
  const str = { type: T.STRING };
  const strings = { type: T.ARRAY, items: str };
  const fields = {
    predict: typedAnswer ? { code: str, output: str } : { code: str, output: str, options: strings },
    fillGap: { code: str, answers: { type: T.ARRAY, items: strings }, hints: strings },
    spotBug: {
      code: str,
      bugLine: { type: T.INTEGER },
      fixLine: { type: T.INTEGER },
      fix: str,
      explanation: str,
      lineHints: { type: T.ARRAY, items: { type: T.OBJECT, properties: { line: { type: T.INTEGER }, hint: str }, required: ['line', 'hint'] } },
    },
  }[type];
  return { type: T.ARRAY, items: { type: T.OBJECT, properties: fields, required: Object.keys(fields) } };
}

/** Gemini's item as a lesson block (lineHints as a {line: hint} map). */
function toBlock(type, item) {
  const block = { type, ...item };
  if (type === 'spotBug' && Array.isArray(item.lineHints)) {
    block.lineHints = Object.fromEntries(item.lineHints.map((h) => [String(h.line), h.hint]));
  }
  if (type === 'spotBug' && block.fixLine === block.bugLine) delete block.fixLine; // the usual case
  return block;
}

/**
 * What a Gemini error means for a batch run: `daily` (a 429 whose retry
 * delay runs for hours: the day's quota is gone, stop), `wait` (a 429 with
 * a short delay: wait `waitMs` and retry), `busy` (503, overloaded: back off
 * and retry), `offline` (no connection: back off and retry, then stop the
 * run) or `other`. The quota names in a 429's text can't be trusted to
 * tell the two apart; the delay can.
 */
function classifyGeminiError(message) {
  const m = String(message);
  if (/\b429\b|quota|RESOURCE_EXHAUSTED/i.test(m)) {
    const s = /retry in ([\d.]+)\s*s/i.exec(m) || /"retryDelay"\s*:\s*"(\d+(?:\.\d+)?)s"/.exec(m);
    const waitMs = s ? Math.ceil(Number(s[1]) * 1000) + 2000 : 60000;
    // The per-minute limit says "retry in 40s"; the daily quota, "retry in
    // 60952s" (until midnight Pacific time).
    return waitMs > 5 * 60 * 1000 ? { kind: 'daily' } : { kind: 'wait', waitMs };
  }
  if (/\b503\b|\b500\b|overloaded|high demand|UNAVAILABLE/i.test(m)) return { kind: 'busy' };
  // No answer at all: the connection dropped (wait and retry; stop if it lasts).
  if (/fetch failed|ECONNRESET|ETIMEDOUT|ENOTFOUND|EAI_AGAIN|ENETUNREACH|socket hang up|network/i.test(m)) return { kind: 'offline' };
  return { kind: 'other' };
}

module.exports = {
  classifyGeminiError, practicePrompt, practiceSchema, toBlock, typed, LANGUAGE_NAMES };
