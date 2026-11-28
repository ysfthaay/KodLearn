import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/services/code_runner.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_parsons.dart';

class FakeRunner implements CodeRunner {
  final List<String> runs = [];
  @override
  Stream<RunEvent> run(String code) {
    runs.add(code);
    return Stream.fromIterable(const [RunStarted(), RunOutput('Alan: 24\n'), RunDone(0)]);
  }

  @override
  void sendInput(String line) {}
  @override
  void stop() {}
  @override
  void dispose() {}
}

const _program = ParsonsBlock(
  lines: ['#include <stdio.h>', 'int main() {', '    int en = 4;', '    int boy = en + 2;', '    printf("%d\\n", en * boy);', '}'],
  distractors: ['    int boy = en - 2;'],
);

const _nested = ParsonsBlock(
  lines: ['int main() {', '    for (int i = 0; i < 3; i++) {', '        printf("%d", i);', '    }', '}'],
  indent: true,
);

Future<FakeRunner> pump(WidgetTester tester, ParsonsBlock block, {VoidCallback? onTried, Size size = const Size(1000, 1200), double scale = 1}) async {
  final runner = FakeRunner();
  tester.view.physicalSize = size;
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
        child: MediaQuery(
          data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale), disableAnimations: true),
          child: Scaffold(body: SingleChildScrollView(child: LessonParsons(block, onTried: onTried))),
        ),
      ),
    ),
  ));
  return runner;
}

/// The lines in the program, top to bottom, from their spoken labels.
List<String> order(WidgetTester tester) => [
      for (final s in tester.widgetList<Semantics>(find.byType(Semantics)))
        if (RegExp(r'^\d+\. satır: (.*?)(, girinti \d)?(, alındı.*)?$').firstMatch(s.properties.label ?? '') case final m?) m.group(1)!,
    ];

/// Moves lines with the "up" buttons until they read [want].
Future<void> solve(WidgetTester tester, List<String> want) async {
  for (var i = 0; i < want.length; i++) {
    var j = order(tester).indexOf(want[i]);
    while (j > i) {
      await tester.tap(find.byTooltip('Yukarı taşı').at(j));
      await tester.pump();
      j--;
    }
  }
}

void main() {
  testWidgets('starts shuffled; a check gives one hint at a time; solved, it says so', (tester) async {
    var tried = 0;
    await pump(tester, _program, onTried: () => tried++);
    final want = _program.lines.map((l) => l.trim()).toList();
    expect(order(tester), isNot(want));
    expect(order(tester), hasLength(7), reason: 'the distractor is in the list too');

    await tester.tap(find.text('Sırayı kontrol et'));
    await tester.pump();
    expect(tried, 1);
    expect(find.textContaining('Doğru sıra!'), findsNothing);
    expect(find.textContaining('satırından önce gelmeli.'), findsOneWidget, reason: 'order first; the distractor is named last');

    // Set the distractor aside, then order the rest.
    await tester.tap(find.byTooltip('Kenara koy').at(order(tester).indexOf('int boy = en - 2;')));
    await tester.pump();
    expect(find.text('KENARA KONANLAR'), findsOneWidget);
    await solve(tester, want);
    await tester.tap(find.text('Sırayı kontrol et'));
    await tester.pump();
    expect(find.textContaining('Doğru sıra!'), findsOneWidget);
  });

  testWidgets('hints: a missing line, an extra line, an order problem', (tester) async {
    await pump(tester, _program);
    final want = _program.lines.map((l) => l.trim()).toList();
    await solve(tester, [...want, 'int boy = en - 2;']);
    await tester.tap(find.text('Sırayı kontrol et'));
    await tester.pump();
    expect(find.textContaining('bu programa ait değil.'), findsOneWidget);

    await tester.tap(find.byTooltip('Kenara koy').at(1)); // "int main() {"
    await tester.pump();
    await tester.tap(find.text('Sırayı kontrol et'));
    await tester.pump();
    expect(find.text('Bir satır eksik: kenara koyduklarına bak.'), findsOneWidget);

    await tester.tap(find.byTooltip('Programa geri ekle').first);
    await tester.pump();
    await tester.tap(find.byTooltip('Kenara koy').at(order(tester).indexOf('int boy = en - 2;')));
    await tester.pump();
    await tester.tap(find.text('Sırayı kontrol et'));
    await tester.pump();
    expect(find.textContaining('satırından önce gelmeli.'), findsOneWidget);
  });

  testWidgets('keyboard: Space picks a line up, arrows move it, Space puts it down', (tester) async {
    await pump(tester, _program);
    final before = order(tester);
    // Tapping a line focuses and picks it up, like Space.
    await tester.tap(find.textContaining(before[0], findRichText: true).first);
    await tester.pump();
    expect(find.bySemanticsLabel(RegExp('alındı, oklarla taşı')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump();
    expect(order(tester)[1], before[0]);
    expect(order(tester)[0], before[1]);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(find.bySemanticsLabel(RegExp('alındı')), findsNothing);
  });

  testWidgets('with indentation: lines start flat and the indentation counts', (tester) async {
    await pump(tester, _nested);
    expect(find.textContaining('girintiyi de ayarla'), findsOneWidget);
    final want = _nested.lines.map((l) => l.trim()).toList();
    await solve(tester, want);
    await tester.tap(find.text('Sırayı kontrol et'));
    await tester.pump();
    expect(find.textContaining('girintisi yanlış.'), findsOneWidget);
    for (final (i, line) in _nested.lines.indexed) {
      final depth = (line.length - line.trimLeft().length) ~/ 4;
      for (var k = 0; k < depth; k++) {
        await tester.tap(find.byTooltip('İçeri al').at(i));
        await tester.pump();
      }
    }
    await tester.tap(find.text('Sırayı kontrol et'));
    await tester.pump();
    expect(find.textContaining('Doğru sıra!'), findsOneWidget);
  });

  testWidgets('Run runs the program as it is now', (tester) async {
    final runner = await pump(tester, _program);
    await tester.tap(find.text('Çalıştır'));
    await tester.pumpAndSettle();
    expect(runner.runs.single.split('\n'), hasLength(7));
    expect(find.text('Alan: 24'), findsOneWidget);
  });

  testWidgets('fits on a phone with large text', (tester) async {
    await pump(tester, _nested, size: const Size(390, 844), scale: 1.6);
    expect(tester.takeException(), isNull);
  });
}
