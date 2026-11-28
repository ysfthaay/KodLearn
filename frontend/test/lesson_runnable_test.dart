import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/services/code_runner.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_player.dart';
import 'package:frontend/widgets/lesson_runnable.dart';

/// Plays back a scripted run and records what the widget sent.
class FakeRunner implements CodeRunner {
  final List<RunEvent> Function(String code) script;
  final runs = <String>[];
  final inputs = <String>[];
  StreamController<RunEvent>? _open;
  FakeRunner(this.script);

  @override
  Stream<RunEvent> run(String code) {
    runs.add(code);
    final c = StreamController<RunEvent>();
    _open = c;
    for (final e in script(code)) {
      c.add(e);
    }
    return c.stream;
  }

  void finish() {
    _open?.add(const RunDone(0));
    _open?.close();
  }

  @override
  void sendInput(String line) => inputs.add(line);
  @override
  void stop() {}
  @override
  void dispose() {}
}

const _hello = '#include <stdio.h>\n\nint main() {\n    printf("Merhaba Dunya!\\n");\n    return 0;\n}';

Future<FakeRunner> pumpBlock(WidgetTester tester, List<RunEvent> Function(String code) script,
    {LessonGoal? goal, LessonEdits? edits, VoidCallback? onTried}) async {
  final runner = FakeRunner(script);
  tester.view.physicalSize = const Size(1000, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: PreferencesController(),
      child: CodeRunnerScope(
        create: () => runner,
        child: Scaffold(
          body: SingleChildScrollView(
            child: LessonRunnable(code: _hello, editKey: '0:0', edits: edits ?? {}, goal: goal, onTried: onTried),
          ),
        ),
      ),
    ),
  ));
  return runner;
}

List<RunEvent> printed(String out) => [const RunStarted(), RunOutput(out), const RunDone(0)];

void main() {
  testWidgets('says it was tried once a run finishes, whatever it printed', (tester) async {
    var tried = 0;
    await pumpBlock(tester, (_) => printed('anything\n'), onTried: () => tried++);
    expect(tried, 0);
    await tester.tap(find.text('Çalıştır'));
    await tester.pumpAndSettle();
    expect(tried, 1);
  });

  testWidgets('Run sends the code and shows the output', (tester) async {
    final runner = await pumpBlock(tester, (_) => printed('Merhaba Dunya!\n'));
    await tester.tap(find.text('Çalıştır'));
    await tester.pumpAndSettle();
    expect(runner.runs, [_hello]);
    expect(find.text('Merhaba Dunya!\n'), findsOneWidget);
  });

  testWidgets('Ctrl+Enter in the code runs it', (tester) async {
    final runner = await pumpBlock(tester, (_) => printed('x\n'));
    await tester.tap(find.byType(TextField).first);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(runner.runs, hasLength(1));
  });

  testWidgets('a program that prints nothing says so', (tester) async {
    await pumpBlock(tester, (_) => [const RunStarted(), const RunDone(0)]);
    await tester.tap(find.text('Çalıştır'));
    await tester.pumpAndSettle();
    expect(find.text('(Program hiçbir şey yazdırmadı.)'), findsOneWidget);
  });

  testWidgets('editing shows "back to the example", which restores the code', (tester) async {
    final edits = <String, String>{};
    await pumpBlock(tester, (_) => printed(''), edits: edits);
    await tester.enterText(find.byType(TextField).first, 'int main() { return 0; }');
    await tester.pump();
    expect(edits['0:0'], 'int main() { return 0; }');
    expect(find.text('Örneğe dön'), findsOneWidget);
    await tester.tap(find.text('Örneğe dön'));
    await tester.pump();
    expect(edits['0:0'], _hello);
    expect(find.text('Örneğe dön'), findsNothing);
  });

  testWidgets('input typed while the program runs is sent to it', (tester) async {
    final runner = await pumpBlock(tester, (_) => [const RunStarted(), const RunOutput('Bir sayi gir: ')]);
    await tester.tap(find.text('Çalıştır'));
    // Still running: the spinner keeps going, so pump instead of settling.
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField).last, '42');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(runner.inputs, ['42']);
    runner.finish();
    await tester.pumpAndSettle();
    expect(find.text('Bir sayi gir: 42\n'), findsOneWidget);
  });

  group('challenge', () {
    const goal = LessonGoal(goal: 'Merhaba KodLearn! yazdır.', expectedOutput: 'Merhaba KodLearn!\n');

    testWidgets('shows the goal and expected output', (tester) async {
      await pumpBlock(tester, (_) => printed(''), goal: goal);
      expect(find.text('Sıra sende'), findsOneWidget);
      expect(find.text('Merhaba KodLearn! yazdır.'), findsOneWidget);
      expect(find.text('Merhaba KodLearn!'), findsOneWidget);
    });

    testWidgets('matching output passes, leniently (case, spaces)', (tester) async {
      await pumpBlock(tester, (_) => printed('merhaba  kodlearn!\n'), goal: goal);
      await tester.tap(find.text('Çalıştır'));
      await tester.pumpAndSettle();
      expect(find.text('Doğru! Çıktın beklenen çıktıyla aynı.'), findsOneWidget);
    });

    testWidgets('different output explains where, gently', (tester) async {
      await pumpBlock(tester, (_) => printed('Merhaba Dunya!\n'), goal: goal);
      await tester.tap(find.text('Çalıştır'));
      await tester.pumpAndSettle();
      expect(find.textContaining('1. satırda fark var'), findsOneWidget);
    });

    testWidgets('a compile error points at the compiler message', (tester) async {
      await pumpBlock(tester, (_) => [const RunError("main.c:4:5: error: expected ';'"), const RunDone(1)], goal: goal);
      await tester.tap(find.text('Çalıştır'));
      await tester.pumpAndSettle();
      expect(find.text('Kod henüz derlenmiyor. Derleyicinin mesajı aşağıda.'), findsOneWidget);
      expect(find.textContaining("error: expected ';'"), findsOneWidget);
    });

    testWidgets('no server: a calm message, nothing breaks', (tester) async {
      await pumpBlock(tester, (_) => [const RunDone(null)], goal: goal);
      await tester.tap(find.text('Çalıştır'));
      await tester.pumpAndSettle();
      expect(find.text('Kod şu an çalıştırılamadı. Bağlantını kontrol edip tekrar dene.'), findsWidgets);
    });
  });

  testWidgets('edits survive leaving the card and coming back', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('tr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: PreferencesController(),
        child: MediaQuery(
          data: const MediaQueryData(size: Size(1200, 1000), disableAnimations: true),
          child: Scaffold(
            body: SingleChildScrollView(
              child: LessonPlayer(topicId: 'ch1-t1', lesson: lessonFor('ch1-t1', 'tr')!, initialCard: 2),
            ),
          ),
        ),
      ),
    ));
    await tester.enterText(find.byType(TextField).first, 'int main() { return 1; }');
    await tester.tap(find.text('Sonraki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Önceki'));
    await tester.pumpAndSettle();
    expect(find.text('int main() { return 1; }'), findsOneWidget);
  });
}
