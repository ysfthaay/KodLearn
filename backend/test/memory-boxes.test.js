// The content generator's checks for memory boxes (docs/lessons-plan.md,
// Phase 7): content/memory.mjs, which `node content/generate.mjs` runs on
// every trace step.
const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { pathToFileURL } = require('node:url');

const load = () => import(pathToFileURL(path.join(__dirname, '../../content/memory.mjs')).href);

const check = async (step) => {
  const { checkMemory } = await load();
  const errors = [];
  checkMemory('step', step, errors);
  return errors;
};

test('a good step: variables, arrays, strings, structs, pointers and the heap', async () => {
  const errors = await check({
    line: 3,
    frames: [
      { fn: 'main', boxes: [
        { name: 'x', addr: '0x10', value: '5' },
        { name: 'a', addr: '0x20', cells: ['1', '2'] },
        { name: 's', addr: '0x30', chars: 'Al' },
        { name: 'o', addr: '0x40', fields: { yas: '2' } },
      ] },
      { fn: 'swap', boxes: [
        { name: 'p', addr: '0x50', points: 'x' },
        { name: 'q', addr: '0x54', points: 'a[1]' },
        { name: 'r', addr: '0x58', points: 's[2]' },
        { name: 't', addr: '0x5c', points: 'o.yas' },
        { name: 'u', addr: '0x60', points: '#1' },
        { name: 'v', addr: '0x64', points: 'NULL' },
        { name: 'w', addr: '0x68', points: 'main:x' },
      ] },
    ],
    heap: [{ name: '#1', addr: '0x80', cells: ['?'], freed: true }],
  });
  assert.deepEqual(errors, []);
});

test('mistakes are caught', async () => {
  const errors = await check({
    line: 1,
    boxes: [
      { name: 'x', addr: '10', value: '5', cells: ['1'] },
      { name: 'x', addr: '0x10', value: 5 },
      { name: 'p', addr: '0x10', points: 'a[9]' },
      { name: 'f', addr: '0x30', value: '1', freed: true },
    ],
  });
  for (const part of ['addr must look like 0x10', 'needs exactly one of', 'value must be a string', 'appears twice',
    'address 0x10 is used by', 'only heap boxes can be freed', 'points to "a[9]"']) {
    assert.ok(errors.some((e) => e.includes(part)), `expected an error about: ${part}\n${errors.join('\n')}`);
  }
});

test('a pointer finds its own frame first, then the others, then the heap', async () => {
  const { resolveTarget } = await load();
  const step = {
    frames: [
      { fn: 'main', boxes: [{ name: 'a', addr: '0x10', value: '1' }] },
      { fn: 'f', boxes: [{ name: 'a', addr: '0x20', value: '2' }] },
    ],
    heap: [{ name: '#1', addr: '0x80', chars: 'hi' }],
  };
  assert.equal(resolveTarget('a', step, 1).box.addr, '0x20');
  assert.equal(resolveTarget('a', step, 0).box.addr, '0x10');
  assert.equal(resolveTarget('main:a', step, 1).box.addr, '0x10');
  assert.equal(resolveTarget('#1[2]', step, 0).index, 2, 'a string\'s \\0 can be pointed at');
  assert.equal(resolveTarget('#1[3]', step, 0), null);
  assert.deepEqual(resolveTarget('NULL', step, 0), { isNull: true });
});
