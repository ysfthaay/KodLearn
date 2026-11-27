// Course content in the app's language (docs/i18n-plan.md, Phase 2).
//
// Turkish is the source: problems.dart, course_content.dart and
// problem_steps.dart. Other languages are overlays generated from
// content/<lang>.json by content/generate.mjs, keyed by the same ids, so
// progress, unlocks and URLs never depend on the language.
//
// [kProblems], [kCourseContent] and [problemSteps] read [contentLanguage],
// which the app builder keeps in step with the shown locale (main.dart).

import 'course_content.dart';
import 'l10n/content_de.dart';
import 'l10n/content_en.dart';
import 'problem_steps.dart';
import 'problems.dart';

class ProblemTranslation {
  final String title;
  final String summary;
  const ProblemTranslation({required this.title, required this.summary});
}

class ContentTranslation {
  final List<String> chapters;
  final Map<String, String> topics;

  /// Problem topic labels ("Döngüler" → "Loops"), keyed by the Turkish label.
  final Map<String, String> problemTopics;
  final Map<String, ProblemTranslation> problems;
  final Map<String, List<String>> steps;

  const ContentTranslation({
    required this.chapters,
    required this.topics,
    required this.problemTopics,
    required this.problems,
    required this.steps,
  });
}

const Map<String, ContentTranslation> _translations = {'en': kContentEn, 'de': kContentDe};

/// Language of the course content ('tr', 'en' or 'de'). Set by the app builder.
String contentLanguage = 'tr';

final _problemCache = <String, List<CourseProblem>>{};
final _courseCache = <String, List<CourseChapter>>{};

List<CourseProblem> localizedProblems([String? language]) {
  final lang = language ?? contentLanguage;
  final t = _translations[lang];
  if (t == null) return kProblemsTr;
  return _problemCache.putIfAbsent(
    lang,
    () => [
      for (final p in kProblemsTr)
        CourseProblem(
          id: p.id,
          title: t.problems[p.id]?.title ?? p.title,
          difficulty: p.difficulty,
          topic: t.problemTopics[p.topic] ?? p.topic,
          chapterIndex: p.chapterIndex,
          summary: t.problems[p.id]?.summary ?? p.summary,
        ),
    ],
  );
}

List<CourseChapter> localizedCourse([String? language]) {
  final lang = language ?? contentLanguage;
  final t = _translations[lang];
  if (t == null) return kCourseContentTr;
  return _courseCache.putIfAbsent(
    lang,
    () => [
      for (var i = 0; i < kCourseContentTr.length; i++)
        CourseChapter(
          title: i < t.chapters.length ? t.chapters[i] : kCourseContentTr[i].title,
          topics: [
            for (final topic in kCourseContentTr[i].topics)
              CourseTopic(id: topic.id, title: t.topics[topic.id] ?? topic.title),
          ],
        ),
    ],
  );
}

/// The step-by-step checklist for a problem, in the content language.
List<String>? problemSteps(String id, [String? language]) =>
    _translations[language ?? contentLanguage]?.steps[id] ?? kProblemSteps[id];

/// "1. Bölüm : C Diline Giriş" → "C Diline Giriş"; "Chapter 1: Arrays" → "Arrays".
String shortChapterTitle(String title) {
  final i = title.indexOf(':');
  return i < 0 ? title : title.substring(i + 1).trim();
}

// ─────────────────────────────────────────────────────────────────────────────
// Starter code. A problem the learner hasn't touched opens with a skeleton
// built from its reviewed steps, as numbered comments in the content
// language: no solution, the same plan as the checklist. Steps that belong
// outside `main` (functions, structs) go above it. Without a problem, the
// editor opens with hello world.
// ─────────────────────────────────────────────────────────────────────────────

/// Step numbers (1-based) that go above `main`: function and struct
/// definitions. The same in every language (step lists align by index).
const Map<String, Set<int>> _stepsAboveMain = {
  '11': {1, 2, 3},
  '12': {1, 2},
  '13': {1, 2, 3},
  '14': {1, 2},
  '15': {1, 2},
  '25': {1, 2},
  '26': {1},
  '27': {1},
  '28': {1, 3},
};

/// Steps the skeleton already does (include stdio.h, write main, return 0).
const Map<String, Set<int>> _stepsInSkeleton = {
  '1': {1, 2, 4},
};

/// The starter for the editor: hello world printing [greeting] when there's
/// no problem, otherwise the problem's step skeleton in [language].
String starterCodeFor(String? problemId, {required String greeting, String? language}) {
  final steps = problemId == null ? null : problemSteps(problemId, language);
  if (steps == null) {
    return '#include <stdio.h>\n\nint main() {\n    printf("$greeting\\n");\n    return 0;\n}';
  }
  final above = _stepsAboveMain[problemId] ?? const <int>{};
  final skip = _stepsInSkeleton[problemId] ?? const <int>{};
  String comment(int i) => '// ${i + 1}. ${steps[i].replaceAll('`', '')}';
  final outside = [for (var i = 0; i < steps.length; i++) if (above.contains(i + 1)) comment(i)];
  final inside = [
    for (var i = 0; i < steps.length; i++)
      if (!above.contains(i + 1) && !skip.contains(i + 1)) '    ${comment(i)}',
  ];
  return [
    '#include <stdio.h>',
    '',
    if (outside.isNotEmpty) ...[...outside, ''],
    'int main() {',
    ...inside,
    '',
    '    return 0;',
    '}',
  ].join('\n');
}

/// Whether [code] is an untouched starter (any language) for [problemId] or
/// the plain hello world, so it may be swapped for the current language's.
bool isUntouchedStarter(String code, String? problemId, Map<String, String> greetings) {
  for (final MapEntry(key: lang, value: greeting) in greetings.entries) {
    if (code == starterCodeFor(null, greeting: greeting)) return true;
    if (problemId != null && code == starterCodeFor(problemId, greeting: greeting, language: lang)) return true;
  }
  return false;
}
