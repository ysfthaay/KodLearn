// Memory boxes (docs/lessons-plan.md, Phase 7): what a trace step may show
// instead of plain variables. Used by lessons.mjs.
//
// A frame has `boxes` (or a step has `boxes`, meaning main only), and a step
// may have a `heap`. Each box has a `name`, a short `addr` ("0x10"), an
// optional `type` and `size` (bytes; per element for arrays and strings),
// and exactly one of:
//   value  "5"                    a plain variable
//   points "x" | "a[2]" | "o.yas" | "main:x" | "NULL"   a pointer
//   cells  ["1", "2", "3"]        an array
//   chars  "Ali"                  a string (shown with its \0)
//   fields {"ad": "\"Ali\""}      a struct
// Heap boxes may be `freed: true`.

export const BOX_KINDS = ['value', 'points', 'cells', 'chars', 'fields'];
const TARGET = /^(?:([A-Za-z_]\w*):)?([A-Za-z_#][\w#]*)(?:\[(\d+)\]|\.([A-Za-z_]\w*))?$/;

/** A step's call stack: `frames`, or plain `vars`/`boxes` meaning main only. */
export const framesOf = (step) => step.frames || [{ fn: 'main', vars: step.vars || {}, ...(step.boxes ? { boxes: step.boxes } : {}) }];

export const hasMemory = (step) => Boolean(step.heap) || framesOf(step).some((f) => f.boxes);

const kindOf = (box) => BOX_KINDS.filter((k) => box[k] !== undefined);

/**
 * Finds what a pointer points at: the frame it's in first, then the other
 * frames from the innermost out, then the heap. `fn:name` picks a frame.
 * Returns the box (and the cell or field) or null; `{ isNull: true }` for NULL.
 */
export function resolveTarget(target, step, ownFrame) {
  if (target === 'NULL') return { isNull: true };
  const m = TARGET.exec(target);
  if (!m) return null;
  const [, fn, name, index, field] = m;
  const frames = framesOf(step);
  const order = [];
  if (fn) {
    for (let f = frames.length - 1; f >= 0; f--) if (frames[f].fn === fn) order.push(frames[f].boxes || []);
  } else {
    if (ownFrame != null && frames[ownFrame]) order.push(frames[ownFrame].boxes || []);
    for (let f = frames.length - 1; f >= 0; f--) if (f !== ownFrame) order.push(frames[f].boxes || []);
    order.push(step.heap || []);
  }
  for (const boxes of order) {
    const box = boxes.find((b) => b.name === name);
    if (!box) continue;
    if (index !== undefined) {
      const count = box.cells ? box.cells.length : box.chars !== undefined ? box.chars.length + 1 : 0;
      return Number(index) < count ? { box, index: Number(index) } : null;
    }
    if (field !== undefined) return box.fields && field in box.fields ? { box, field } : null;
    return { box };
  }
  return null;
}

function checkBox(where, box, errors) {
  if (!box || typeof box.name !== 'string' || !box.name) { errors.push(`${where}: a box needs a name`); return; }
  const at = `${where} box ${box.name}`;
  if (!/^0x[0-9a-f]+$/i.test(box.addr || '')) errors.push(`${at}: addr must look like 0x10`);
  const kinds = kindOf(box);
  if (kinds.length !== 1) errors.push(`${at}: needs exactly one of ${BOX_KINDS.join(', ')}`);
  if (box.type !== undefined && typeof box.type !== 'string') errors.push(`${at}: type must be a string`);
  if (box.size !== undefined && !(Number.isInteger(box.size) && box.size > 0)) errors.push(`${at}: size must be a positive whole number`);
  if (box.value !== undefined && typeof box.value !== 'string') errors.push(`${at}: value must be a string`);
  if (box.points !== undefined && typeof box.points !== 'string') errors.push(`${at}: points must be a string`);
  if (box.cells !== undefined && (!Array.isArray(box.cells) || box.cells.length === 0 || box.cells.some((c) => typeof c !== 'string'))) {
    errors.push(`${at}: cells must be a non-empty list of strings`);
  }
  if (box.chars !== undefined && typeof box.chars !== 'string') errors.push(`${at}: chars must be a string`);
  if (box.fields !== undefined && (typeof box.fields !== 'object' || Array.isArray(box.fields) || !Object.keys(box.fields).length
      || Object.values(box.fields).some((v) => typeof v !== 'string'))) {
    errors.push(`${at}: fields must map names to strings`);
  }
  if (box.freed !== undefined && typeof box.freed !== 'boolean') errors.push(`${at}: freed must be true or false`);
}

/** Checks one step's boxes: shapes, unique names per area, unique addresses, pointers that resolve. */
export function checkMemory(where, step, errors) {
  const frames = framesOf(step);
  const addrs = new Map();
  const area = (boxes, label, heap) => {
    if (!Array.isArray(boxes)) { errors.push(`${where}: ${label} boxes must be a list`); return; }
    const names = new Set();
    for (const box of boxes) {
      checkBox(`${where} ${label}`, box, errors);
      if (!box?.name) continue;
      if (names.has(box.name)) errors.push(`${where} ${label}: box ${box.name} appears twice`);
      names.add(box.name);
      if (box.freed !== undefined && !heap) errors.push(`${where} ${label} box ${box.name}: only heap boxes can be freed`);
      const addr = String(box.addr).toLowerCase();
      if (addrs.has(addr)) errors.push(`${where}: address ${box.addr} is used by ${addrs.get(addr)} and ${box.name}`);
      addrs.set(addr, box.name);
    }
  };
  frames.forEach((f, i) => {
    if (f.boxes && f.vars && Object.keys(f.vars).length) errors.push(`${where} ${f.fn}(): use vars or boxes, not both`);
    if (f.boxes) area(f.boxes, `${f.fn}()`, false);
  });
  if (step.heap !== undefined) area(step.heap, 'heap', true);
  const pointers = [
    ...frames.flatMap((f, i) => (Array.isArray(f.boxes) ? f.boxes : []).map((box) => [box, i])),
    ...(Array.isArray(step.heap) ? step.heap : []).map((box) => [box, null]),
  ];
  for (const [box, i] of pointers) {
    if (typeof box?.points === 'string' && !resolveTarget(box.points, step, i)) {
      errors.push(`${where}: pointer ${box.name} points to "${box.points}", which isn't there`);
    }
  }
}

/** The box as Dart (frontend/lib/data/lessons.dart MemBox). */
export function boxDart(box, q) {
  const parts = [`name: ${q(box.name)}`, `addr: ${q(box.addr)}`];
  if (box.type !== undefined) parts.push(`type: ${q(box.type)}`);
  if (box.size !== undefined) parts.push(`size: ${box.size}`);
  if (box.value !== undefined) parts.push(`value: ${q(box.value)}`);
  if (box.points !== undefined) parts.push(`points: ${q(box.points)}`);
  if (box.cells !== undefined) parts.push(`cells: [${box.cells.map(q).join(', ')}]`);
  if (box.chars !== undefined) parts.push(`chars: ${q(box.chars)}`);
  if (box.fields !== undefined) parts.push(`fields: {${Object.entries(box.fields).map(([k, v]) => `${q(k)}: ${q(v)}`).join(', ')}}`);
  if (box.freed) parts.push('freed: true');
  return `MemBox(${parts.join(', ')})`;
}

/** The box in the review docs: `x=5`, `p→x`, `a=[1, 2]`, `s="Ali"`, `o={ad: …}`. */
export function boxText(box) {
  const v = box.value !== undefined ? `=${box.value}`
    : box.points !== undefined ? `→${box.points}`
    : box.cells ? `=[${box.cells.join(', ')}]`
    : box.chars !== undefined ? `="${box.chars}"`
    : `={${Object.entries(box.fields || {}).map(([k, x]) => `${k}: ${x}`).join(', ')}}`;
  return `${box.name}${v}${box.freed ? ' (freed)' : ''}`;
}
