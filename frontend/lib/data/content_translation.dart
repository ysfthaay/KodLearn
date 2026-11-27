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
