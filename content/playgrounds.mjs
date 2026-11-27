// Topic playgrounds (docs/lessons-plan.md, Phase 8): small widgets inside
// lessons. This file checks them, writes their Dart, and holds the struct
// layout rule that the backend test compares with real gcc output.
//
//   printfBench  { formats: ["%d", "%5d", "%.2f", "%s" …] }
//   loopSlider   { variable, start, end, step, op }            op: < <= > >= !=
//   ifFlow       { variable, min, max, value, branches: [{ cond, then }], else }
//                cond: "op n" or "% m op n", e.g. ">= 90", "% 2 == 0"
//   precedence   { expressions: ["2 + 3 * 4", …] }             integers, ( ), * / % + - < <= > >= == !=
//   structLayout { name, fields: [{ type, name }] }            type: char short int float long double, "T *", "T[n]"

export const PLAYGROUND_FIELDS = {
  printfBench: ['formats'],
  loopSlider: ['variable', 'op'],
  ifFlow: ['variable', 'branches', 'else'],
  precedence: ['expressions'],
  structLayout: ['name', 'fields'],
};

export const PRINTF_SPEC = /^%([-+ 0]*)(\d+)?(?:\.(\d+))?([diuxXocsfeE%])$/;
const LOOP_OPS = ['<', '<=', '>', '>=', '!='];
const COND = /^(?:%\s*(\d+)\s*)?(==|!=|<=|>=|<|>)\s*(-?\d+)$/;
const SCALARS = { char: 1, short: 2, int: 4, float: 4, long: 8, double: 8 };

/** Size and alignment of a field type on a 64-bit machine (gcc, x86-64 and arm64 alike). */
export function typeInfo(type) {
  const t = String(type).trim();
  if (t.endsWith('*')) return { size: 8, align: 8 };
  const arr = /^(.+?)\s*\[(\d+)\]$/.exec(t);
  if (arr) {
    const inner = typeInfo(arr[1]);
    return inner && { size: inner.size * Number(arr[2]), align: inner.align };
  }
  const size = SCALARS[t];
  return size ? { size, align: size } : null;
}

/** Field offsets, padding and sizeof, the way the compiler lays a struct out. */
export function structLayout(fields) {
  let offset = 0;
  let align = 1;
  const placed = [];
  for (const f of fields) {
    const info = typeInfo(f.type);
    offset = Math.ceil(offset / info.align) * info.align;
    placed.push({ ...f, offset, size: info.size });
    offset += info.size;
    align = Math.max(align, info.align);
  }
  return { fields: placed, size: Math.ceil(offset / align) * align };
}

/** Tokens of a precedence expression, or null if it isn't one we can show. */
export function exprTokens(text) {
  const tokens = String(text).match(/\d+|<=|>=|==|!=|[-+*/%()<>]|\S/g) || [];
  return tokens.every((t) => /^(\d+|<=|>=|==|!=|[-+*/%()<>])$/.test(t)) ? tokens : null;
}

/** Evaluates like C on ints; returns null on a syntax error or division by zero. */
export function evalExpr(text) {
  const tokens = exprTokens(text);
  if (!tokens || !tokens.length) return null;
  let i = 0;
  const levels = [['==', '!='], ['<', '<=', '>', '>='], ['+', '-'], ['*', '/', '%']];
  const parse = (level) => {
    if (level === levels.length) return unary();
    let left = parse(level + 1);
    while (left !== null && levels[level].includes(tokens[i])) {
      const op = tokens[i++];
      const right = parse(level + 1);
      if (right === null) return null;
      left = apply(op, left, right);
    }
    return left;
  };
  const unary = () => {
    if (tokens[i] === '-') { i++; const v = unary(); return v === null ? null : -v; }
    if (tokens[i] === '(') {
      i++;
      const v = parse(0);
      if (tokens[i++] !== ')') return null;
      return v;
    }
    return /^\d+$/.test(tokens[i] || '') ? Number(tokens[i++]) : null;
  };
  const apply = (op, a, b) => {
    if (a === null || b === null) return null;
    switch (op) {
      case '*': return a * b;
      case '/': return b === 0 ? null : Math.trunc(a / b);
      case '%': return b === 0 ? null : a % b;
      case '+': return a + b;
      case '-': return a - b;
      case '<': return a < b ? 1 : 0;
      case '<=': return a <= b ? 1 : 0;
      case '>': return a > b ? 1 : 0;
      case '>=': return a >= b ? 1 : 0;
      case '==': return a === b ? 1 : 0;
      default: return a !== b ? 1 : 0;
    }
  };
  const v = parse(0);
  return i === tokens.length ? v : null;
}

const int = (v) => Number.isInteger(v);

export function checkPlayground(where, b, errors) {
  switch (b.type) {
    case 'printfBench':
      if (!Array.isArray(b.formats) || !b.formats.length) errors.push(`${where}: printfBench needs formats`);
      else for (const f of b.formats) if (!PRINTF_SPEC.test(f)) errors.push(`${where}: printfBench format "${f}" isn't one conversion`);
      break;
    case 'loopSlider':
      if (!/^[a-z_]\w*$/i.test(b.variable)) errors.push(`${where}: loopSlider variable must be a name`);
      if (!LOOP_OPS.includes(b.op)) errors.push(`${where}: loopSlider op must be one of ${LOOP_OPS.join(' ')}`);
      if (![b.start, b.end, b.step].every(int) || b.step === 0) errors.push(`${where}: loopSlider start, end and step must be whole numbers, step not 0`);
      break;
    case 'ifFlow':
      if (!/^[a-z_]\w*$/i.test(b.variable)) errors.push(`${where}: ifFlow variable must be a name`);
      if (![b.min, b.max, b.value].every(int) || b.min >= b.max || b.value < b.min || b.value > b.max) {
        errors.push(`${where}: ifFlow needs whole min < max and a value between them`);
      }
      if (!Array.isArray(b.branches) || !b.branches.length) errors.push(`${where}: ifFlow needs branches`);
      else for (const br of b.branches) {
        if (!COND.test(String(br.cond || '').trim())) errors.push(`${where}: ifFlow condition "${br.cond}" should look like ">= 90" or "% 2 == 0"`);
        if (typeof br.then !== 'string' || !br.then) errors.push(`${where}: ifFlow branch needs "then"`);
      }
      break;
    case 'precedence':
      if (!Array.isArray(b.expressions) || !b.expressions.length) errors.push(`${where}: precedence needs expressions`);
      else for (const e of b.expressions) if (evalExpr(e) === null) errors.push(`${where}: precedence can't evaluate "${e}"`);
      break;
    case 'structLayout':
      if (!/^[a-z_]\w*$/i.test(b.name)) errors.push(`${where}: structLayout name must be a name`);
      if (!Array.isArray(b.fields) || b.fields.length < 2) errors.push(`${where}: structLayout needs 2+ fields`);
      else for (const f of b.fields) {
        if (!/^[a-z_]\w*$/i.test(f.name || '')) errors.push(`${where}: structLayout field needs a name`);
        if (!typeInfo(f.type || '')) errors.push(`${where}: structLayout can't size type "${f.type}"`);
      }
      break;
  }
}

/** The C program the backend test compiles to check a struct's layout. */
export function structProgram(b) {
  const decl = b.fields.map((f) => {
    const arr = /^(.+?)\s*\[(\d+)\]$/.exec(f.type);
    return arr ? `    ${arr[1]} ${f.name}[${arr[2]}];` : `    ${f.type} ${f.name};`;
  }).join('\n');
  const prints = b.fields.map((f) => `    printf("%zu\\n", offsetof(struct ${b.name}, ${f.name}));`).join('\n');
  return `#include <stdio.h>\n#include <stddef.h>\n\nstruct ${b.name} {\n${decl}\n};\n\nint main() {\n${prints}\n    printf("%zu\\n", sizeof(struct ${b.name}));\n    return 0;\n}`;
}

export function playgroundDart(b, q) {
  switch (b.type) {
    case 'printfBench': return `PrintfBenchBlock([${b.formats.map(q).join(', ')}])`;
    case 'loopSlider':
      return `LoopSliderBlock(variable: ${q(b.variable)}, start: ${b.start}, end: ${b.end}, step: ${b.step}, op: ${q(b.op)})`;
    case 'ifFlow':
      return `IfFlowBlock(variable: ${q(b.variable)}, min: ${b.min}, max: ${b.max}, value: ${b.value}, branches: [${b.branches
        .map((br) => `IfBranch(${q(br.cond.trim())}, ${q(br.then)})`).join(', ')}], otherwise: ${q(b.else)})`;
    case 'precedence': return `PrecedenceBlock([${b.expressions.map(q).join(', ')}])`;
    case 'structLayout':
      return `StructLayoutBlock(name: ${q(b.name)}, fields: [${b.fields.map((f) => `StructField(${q(f.type)}, ${q(f.name)})`).join(', ')}])`;
    default: return null;
  }
}

export function playgroundText(b) {
  switch (b.type) {
    case 'printfBench': return `*printf bench:* ${b.formats.map((f) => '`' + f + '`').join(' ')}`;
    case 'loopSlider': return `*Loop sliders:* \`for (int ${b.variable} = ${b.start}; ${b.variable} ${b.op} ${b.end}; ${b.variable} += ${b.step})\``;
    case 'ifFlow': return `*if/else flow:* ${b.branches.map((br) => `\`${b.variable} ${br.cond}\` → ${br.then}`).join(' · ')} · else → ${b.else} (${b.variable} from ${b.min} to ${b.max})`;
    case 'precedence': return `*Operator precedence:* ${b.expressions.map((e) => '`' + e + '`').join(' · ')}`;
    case 'structLayout': return `*Struct layout:* \`struct ${b.name} { ${b.fields.map((f) => `${f.type} ${f.name};`).join(' ')} }\``;
    default: return null;
  }
}
