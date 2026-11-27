const test = require('node:test');
const assert = require('node:assert/strict');
const { LESSON_POINTS, lessonExists } = require('../src/data/lessons');

test('lesson points are small: 2, a problem gives 10', () => {
  assert.equal(LESSON_POINTS, 2);
});

test('only lessons that exist can be completed', () => {
  assert.equal(lessonExists('ch1-t1'), true);
  assert.equal(lessonExists('ch9-t9'), false, 'made-up ids earn nothing');
  assert.equal(lessonExists('__proto__'), false);
  assert.equal(lessonExists(undefined), false);
  assert.equal(lessonExists(['ch1-t1']), false);
});
