// A small in-memory limiter per learner (docs/lessons-plan.md, Phase 4):
// at most `max` calls in a sliding window of `windowMs`. Enough for one
// server; it resets on restart.

function createLimiter({ max, windowMs, now = () => Date.now() }) {
  const calls = new Map();
  return function allow(key) {
    const t = now();
    const recent = (calls.get(key) || []).filter((at) => t - at < windowMs);
    if (recent.length >= max) {
      calls.set(key, recent);
      return false;
    }
    recent.push(t);
    calls.set(key, recent);
    return true;
  };
}

module.exports = { createLimiter };
