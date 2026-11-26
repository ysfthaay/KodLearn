import '../data/problems.dart';

/// The learner's next step: the first problem, in course order (chapter by
/// chapter, Kolay → Orta → Zor), that is unlocked and not yet solved.
/// Null when everything reachable is solved.
CourseProblem? nextProblem({
  required bool Function(CourseProblem) isUnlocked,
  required Set<String> completed,
}) {
  for (final p in kProblems) {
    if (isUnlocked(p) && !completed.contains(p.id)) return p;
  }
  return null;
}
