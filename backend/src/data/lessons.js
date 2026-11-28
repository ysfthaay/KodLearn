// Which topics have a lesson (docs/lessons-plan.md). Written by
// `node content/generate.mjs` from content/lessons/tr/, so points can only be
// awarded for lessons that really exist.

let topics = {};
try {
  ({ topics } = require('./l10n/lessons.json'));
} catch (_) {
  console.error('Lesson list missing; run node content/generate.mjs');
}

// Decision 1: a finished lesson is worth 2 points, once per topic.
const LESSON_POINTS = 2;

/** True when `topicId` (a string like "ch1-t1") has a lesson. */
function lessonExists(topicId) {
  return typeof topicId === 'string' && Object.prototype.hasOwnProperty.call(topics, topicId);
}

/** How many cards a lesson has (0 for an unknown topic). */
function cardCount(topicId) {
  return lessonExists(topicId) ? Number(topics[topicId].cards) || 0 : 0;
}

module.exports = { LESSON_POINTS, lessonExists, cardCount };
