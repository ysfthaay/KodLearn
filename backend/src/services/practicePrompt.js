// The request to Gemini for practice variations (docs/next-steps-plan.md,
// Phase 4). Pure, so it's tested; scripts/generate-practice.js sends it.

const LANGUAGE_NAMES = { tr: 'Turkish', en: 'English', de: 'German' };

const SHAPES = {
  predict: `{"type": "predict", "code": "<the program>", "output": "<exactly what it prints, newlines as \\n>", "options": ["<3 answers>", "<exactly one equal to output>", "<the others typical beginner mistakes>"]}`,
  fillGap: `{"type": "fillGap", "code": "<the program with 1 or 2 gaps written as ___>", "answers": [["<accepted answers for gap 1>"], ["<gap 2, if any>"]], "hints": ["<one hint per gap>"]}`,
  spotBug: `{"type": "spotBug", "code": "<the program with exactly one bug>", "bugLine": <1-based line of the bug>, "fix": "<that whole line, corrected, without indentation, including any { or } it has>", "explanation": "<what's wrong and how to fix it>", "lineHints": [{"line": <another line number>, "hint": "<why that line is fine>"}]}`,
};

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
    '- No keyboard input: no scanf, getchar, gets or stdin.',
    `- Text the program prints uses only plain ASCII letters (no letters like ç ğ ı ö ş ü ä ß).`,
    `- Variable and function names are ${language} words written in plain ASCII letters.`,
    `- Hints, explanations and line hints are in ${language}: short, friendly, speaking to the learner as "you". Put code in \`backticks\`; no other formatting.`,
    '- Be exact: the compiler will run every program and drop any exercise whose answer is wrong.',
    '- Explanations must fit the new code exactly (its values and what it really does), not the example.',
    '',
    `Answer with a JSON array of ${count} objects of this shape:`,
    SHAPES[block.type],
  ].join('\n');
}

/**
 * The JSON shape Gemini must answer in (responseSchema), so the reply is
 * always parseable. Built from the SDK's SchemaType.
 */
function practiceSchema(type, T) {
  const str = { type: T.STRING };
  const strings = { type: T.ARRAY, items: str };
  const fields = {
    predict: { code: str, output: str, options: strings },
    fillGap: { code: str, answers: { type: T.ARRAY, items: strings }, hints: strings },
    spotBug: {
      code: str,
      bugLine: { type: T.INTEGER },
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
  return block;
}

module.exports = { practicePrompt, practiceSchema, toBlock, LANGUAGE_NAMES };
