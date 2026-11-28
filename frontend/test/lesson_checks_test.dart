import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/services/code_runner.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_checks.dart';

class ScriptRunner implements CodeRunner {
  final List<RunEvent> events;
  int runs = 0;
  ScriptRunner(this.events);
  @override
  Stream<RunEvent> run(String code) {
    runs++;
    return Stream.fromIterable(events);
  }

  @override
  void sendInput(String line) {}
  @override
  void stop() {}
  @override
  void dispose() {}
}

Future<void> pump(WidgetTester tester, Widget child,
    {CodeRunner? runner, AppPreferences prefs = AppPreferences.defaults}) async {
  tester.view.physicalSize = const Size(1000, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: PreferencesController()..setForTest(prefs),
      child: CodeRunnerScope(
        create: () => runner ?? ScriptRunner(const [RunDone(null)]),
        child: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    ),
  ));
}

const _quiz = QuizBlock(question: 'Ne yapar?', options: [
  QuizOption(text: 'Satır atlar', correct: true, why: 'Çünkü satır sonu.'),
  QuizOption(text: 'Programı bitirir', correct: false, why: 'Onu return yapar.'),
]);

const _predict = PredictBlock(
  code: 'int main() { printf("C "); printf("x\\n"); }',
  output: 'C x\n',
  options: ['C\nx', 'C x'],
);

const _fill = FillGapBlock(
  code: '#include <___>\nint main() { ___("hi"); }',
  answers: [['stdio.h'], ['printf']],
  hints: ['Birinci ipucu', 'İkinci ipucu'],
);

const _bug = SpotBugBlock(
  code: 'a\nb\nc\nd',
  bugLine: 3,
  explanation: 'Üçüncü satırda ; eksik.',
  lineHints: {1: 'Birinci satır doğru.'},
);

void main() {
  group('quiz', () {
    testWidgets('a wrong pick explains why, gently; the right pick confirms', (tester) async {
      await pump(tester, const LessonQuiz(_quiz));
      await tester.tap(find.text('Programı bitirir'));
      await tester.pump();
      expect(find.text('Tam değil. Onu return yapar.'), findsOneWidget);
      await tester.tap(find.text('Satır atlar'));
      await tester.pump();
      expect(find.text('Doğru! Çünkü satır sonu.'), findsOneWidget);
    });

    testWidgets('options are labelled buttons and work by keyboard', (tester) async {
      await pump(tester, const LessonQuiz(_quiz));
      expect(find.bySemanticsLabel('A. Seçenek 1: Satır atlar'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.textContaining('Doğru!'), findsOneWidget);
    });
  });

  group('predict', () {
    testWidgets('a real run reveals the output beside the guess', (tester) async {
      final runner = ScriptRunner(const [RunStarted(), RunOutput('C x\n'), RunDone(0)]);
      await pump(tester, const LessonPredict(_predict), runner: runner);
      expect(tester.widget<FilledButton>(find.ancestor(of: find.text('Çalıştır ve gör'), matching: find.byType(FilledButton))).onPressed,
          isNull, reason: 'no guess yet');
      await tester.tap(find.text('C x'));
      await tester.pump();
      await tester.tap(find.text('Çalıştır ve gör'));
      await tester.pumpAndSettle();
      expect(runner.runs, 1);
      expect(find.text('Tahminin doğru!'), findsOneWidget);
      expect(find.text('GERÇEK ÇIKTI'), findsOneWidget);
    });

    testWidgets('a line break counts: "C" and "x" on two lines is a different guess', (tester) async {
      await pump(tester, const LessonPredict(_predict), runner: ScriptRunner(const [RunStarted(), RunOutput('C x\n'), RunDone(0)]));
      await tester.tap(find.text('C\nx'));
      await tester.pump();
      await tester.tap(find.text('Çalıştır ve gör'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Tahminin biraz farklıydı'), findsOneWidget);
    });

    testWidgets('without a runner the stored output is shown', (tester) async {
      await pump(tester, const LessonPredict(PredictBlock(code: 'x', output: 'C x\n')));
      await tester.enterText(find.byType(TextField), 'C x');
      await tester.pump();
      await tester.tap(find.text('Çalıştır ve gör'));
      await tester.pumpAndSettle();
      expect(find.text('Tahminin doğru!'), findsOneWidget);
    });
  });

  group('fill the gap', () {
    testWidgets('checks each blank ignoring spaces; "show the answer" fills them', (tester) async {
      await pump(tester, const LessonFillGap(_fill));
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), ' stdio.h ');
      await tester.enterText(fields.at(1), 'print');
      await tester.tap(find.text('Kontrol et'));
      await tester.pump();
      expect(find.text('1/2 boşluk doğru. İşaretli olana tekrar bak.'), findsOneWidget);
      await tester.tap(find.text('Cevabı göster'));
      await tester.pump();
      expect(find.text('Hepsi doğru!'), findsOneWidget);
      expect(find.text('printf'), findsOneWidget);
    });

    testWidgets('hints come one at a time with "Hints one at a time"', (tester) async {
      await pump(tester, const LessonFillGap(_fill), prefs: AppPreferences.defaults.withValue('progressiveHints', true));
      await tester.tap(find.text('İpucu'));
      await tester.pump();
      expect(find.text('Birinci ipucu'), findsOneWidget);
      expect(find.text('İkinci ipucu'), findsNothing);
      await tester.tap(find.text('Sonraki ipucu'));
      await tester.pump();
      expect(find.text('İkinci ipucu'), findsOneWidget);
    });

    testWidgets('without that setting, all hints at once', (tester) async {
      await pump(tester, const LessonFillGap(_fill));
      await tester.tap(find.text('İpucu'));
      await tester.pump();
      expect(find.text('Birinci ipucu'), findsOneWidget);
      expect(find.text('İkinci ipucu'), findsOneWidget);
    });
  });

  group('spot the bug', () {
    testWidgets('wrong lines get their hint or a general nudge; the answer appears after two tries', (tester) async {
      await pump(tester, const LessonSpotBug(_bug));
      await tester.tap(find.bySemanticsLabel('1. satır: a'));
      await tester.pump();
      expect(find.text('Birinci satır doğru.'), findsOneWidget);
      expect(find.text('Cevabı göster'), findsNothing);
      await tester.tap(find.bySemanticsLabel('2. satır: b'));
      await tester.pump();
      expect(find.text('Bu satır doğru görünüyor. Başka bir satıra bak.'), findsOneWidget);
      await tester.tap(find.text('Cevabı göster'));
      await tester.pump();
      expect(find.text('Buldun! Üçüncü satırda ; eksik.'), findsOneWidget);
    });

    testWidgets('arrow keys move between lines and Enter picks one', (tester) async {
      await pump(tester, const LessonSpotBug(_bug));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab); // first line
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.text('Buldun! Üçüncü satırda ; eksik.'), findsOneWidget);
    });
  });

  group('lesson completion', () {
    testWidgets('each check says it was tried, right or not', (tester) async {
      var tried = 0;
      await pump(tester, LessonQuiz(_quiz, onTried: () => tried++));
      await tester.tap(find.text('Programı bitirir'));
      await tester.pump();
      expect(tried, 1, reason: 'a wrong answer counts too');

      tried = 0;
      await pump(tester, LessonFillGap(_fill, onTried: () => tried++));
      await tester.tap(find.text('Kontrol et'));
      await tester.pump();
      expect(tried, 1);

      tried = 0;
      await pump(tester, LessonSpotBug(_bug, onTried: () => tried++));
      await tester.tap(find.bySemanticsLabel('1. satır: a'));
      await tester.pump();
      expect(tried, 1);

      tried = 0;
      await pump(tester, LessonPredict(_predict, onTried: () => tried++),
          runner: ScriptRunner(const [RunStarted(), RunOutput('C x\n'), RunDone(0)]));
      await tester.tap(find.text('C x'));
      await tester.pump();
      expect(tried, 0, reason: 'picking a guess is not trying yet');
      await tester.tap(find.text('Çalıştır ve gör'));
      await tester.pumpAndSettle();
      expect(tried, 1);
    });
  });
}
