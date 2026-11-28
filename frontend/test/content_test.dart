import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/data/course_content.dart';
import 'package:frontend/data/problem_steps.dart';
import 'package:frontend/data/problems.dart';

/// Letters that exist in Turkish but not in English or German.
final _turkishOnly = RegExp('[ğışĞİŞ]');

void main() {
  tearDown(() => contentLanguage = 'tr');

  for (final lang in ['en', 'de']) {
    group(lang, () {
      test('every problem is translated, with the same ids and facts', () {
        final problems = localizedProblems(lang);
        expect(problems.map((p) => p.id), kProblemsTr.map((p) => p.id));
        for (var i = 0; i < problems.length; i++) {
          final p = problems[i], src = kProblemsTr[i];
          expect(p.difficulty, src.difficulty, reason: 'difficulty stays the stored value');
          expect(p.chapterIndex, src.chapterIndex);
          for (final text in [p.title, p.topic, p.summary]) {
            expect(text, isNot(matches(_turkishOnly)), reason: 'problem ${p.id}: "$text"');
          }
        }
        // Not just copies of the Turkish (a few titles, like FizzBuzz, are the same).
        final same = [for (var i = 0; i < problems.length; i++) if (problems[i].title == kProblemsTr[i].title) problems[i].id];
        expect(same.length, lessThan(3), reason: 'untranslated titles: $same');
      });

      test('every chapter and topic is translated, ids unchanged', () {
        final course = localizedCourse(lang);
        expect(course.length, kCourseContentTr.length);
        for (var i = 0; i < course.length; i++) {
          expect(course[i].title, isNot(kCourseContentTr[i].title));
          expect(course[i].topics.map((t) => t.id), kCourseContentTr[i].topics.map((t) => t.id));
          for (final t in course[i].topics) {
            expect(t.title, isNot(matches(_turkishOnly)), reason: '${t.id}: "${t.title}"');
          }
        }
      });

      test('every problem has the same number of steps as the Turkish', () {
        for (final p in kProblemsTr) {
          final steps = problemSteps(p.id, lang)!;
          expect(steps.length, kProblemSteps[p.id]!.length, reason: 'problem ${p.id}');
          for (final s in steps) {
            expect(s, isNot(matches(_turkishOnly)), reason: 'problem ${p.id}: "$s"');
          }
        }
      });
    });
  }

  test('the catalog follows the content language; Turkish is the default', () {
    expect(kProblems.first.title, 'Merhaba Dünya');
    contentLanguage = 'en';
    expect(kProblems.first.title, 'Hello World');
    expect(findProblemById('7')!.topic, 'Conditions');
    expect(findTopicById('ch2-t2')!.topic.title, 'C for Loop');
    expect(problemSteps('1')!.first, 'Include the `stdio.h` library.');
    contentLanguage = 'de';
    expect(kCourseContent.first.title, 'Kapitel 1: Einführung in C');
    contentLanguage = 'fr';
    expect(kProblems.first.title, 'Merhaba Dünya', reason: 'unknown languages fall back to Turkish');
  });

  test('short chapter titles drop the chapter number', () {
    expect(shortChapterTitle('1. Bölüm : C Diline Giriş'), 'C Diline Giriş');
    expect(shortChapterTitle('Chapter 5: Pointers'), 'Pointers');
    expect(shortChapterTitle('Arrays'), 'Arrays');
  });

  group('starter templates', () {
    const greetings = {'tr': 'Merhaba Dunya!', 'en': 'Hello World!', 'de': 'Hallo Welt!'};

    test('every problem, every language: a compilable skeleton with its steps as comments', () {
      for (final lang in ['tr', 'en', 'de']) {
        for (final p in kProblemsTr) {
          final code = starterCodeFor(p.id, greeting: greetings[lang]!, language: lang);
          expect(code, startsWith('#include <stdio.h>\n'), reason: '$lang ${p.id}');
          expect(code, contains('int main() {'));
          expect(code, contains('    return 0;\n}'));
          expect(RegExp(r'^\s*// \d+\. ', multiLine: true).hasMatch(code), isTrue, reason: '$lang ${p.id}');
          // Comments only: no statements beyond the skeleton (never the solution).
          final statements = code
              .split('\n')
              .map((l) => l.trim())
              .where((l) => l.isNotEmpty && !l.startsWith('//'))
              .toList();
          expect(statements, ['#include <stdio.h>', 'int main() {', 'return 0;', '}'], reason: '$lang ${p.id}');
          if (lang != 'tr') expect(code, isNot(matches(_turkishOnly)), reason: '$lang ${p.id}');
        }
      }
    });

    test('function and struct steps sit above main', () {
      final code = starterCodeFor('11', greeting: '', language: 'en');
      expect(code.indexOf('// 1. Define a function called factorial'), lessThan(code.indexOf('int main()')));
      expect(code.indexOf('// 4. In main'), greaterThan(code.indexOf('int main()')));
    });

    test("an untouched starter in any language is recognised, the learner's code isn't", () {
      for (final lang in ['tr', 'en', 'de']) {
        expect(isUntouchedStarter(starterCodeFor('7', greeting: greetings[lang]!, language: lang), '7', greetings), isTrue);
        expect(isUntouchedStarter(starterCodeFor(null, greeting: greetings[lang]!), '7', greetings), isTrue);
      }
      final edited = starterCodeFor('7', greeting: '', language: 'en').replaceFirst('return 0;', 'int n = 14;\n    return 0;');
      expect(isUntouchedStarter(edited, '7', greetings), isFalse);
      expect(isUntouchedStarter(starterCodeFor('8', greeting: '', language: 'en'), '7', greetings), isFalse);
    });
  });
}
