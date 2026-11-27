import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_trace.dart';

const _counter = TraceBlock(
  code: '#include <stdio.h>\n\nint main() {\n    int sayac = 3;\n    sayac = sayac + 2;\n    printf("%d\\n", sayac);\n    return 0;\n}',
  steps: [
    TraceStep(line: 4, frames: [TraceFrame(fn: 'main', vars: {'sayac': '3'})], note: 'Oluşturuldu.'),
    TraceStep(line: 5, frames: [TraceFrame(fn: 'main', vars: {'sayac': '5'})]),
    TraceStep(line: 6, frames: [TraceFrame(fn: 'main', vars: {'sayac': '5'})], out: '5\n'),
  ],
);

const _call = TraceBlock(
  code: 'int kare(int n) {\n    return n * n;\n}\n\nint main() {\n    int s = kare(4);\n}',
  steps: [
    TraceStep(line: 6, frames: [
      TraceFrame(fn: 'main', vars: {'s': '?'}),
      TraceFrame(fn: 'kare', vars: {'n': '4'}),
    ]),
    TraceStep(line: 2, frames: [TraceFrame(fn: 'main', vars: {'s': '16'})]),
  ],
);

Future<void> pump(WidgetTester tester, TraceBlock block,
    {bool reduceMotion = true, Size size = const Size(1100, 900), VoidCallback? onTried}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: PreferencesController(),
      child: MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: reduceMotion),
        child: Scaffold(body: SingleChildScrollView(child: LessonTrace(block, onTried: onTried))),
      ),
    ),
  ));
}

void main() {
  testWidgets('starts before the first line; Next, Back and Restart move one step', (tester) async {
    await pump(tester, _counter);
    expect(find.text('Adım 0 / 3'), findsOneWidget);
    expect(find.text('Henüz değişken yok.'), findsOneWidget);

    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.textContaining('4. satır çalıştı. Oluşturuldu.'), findsOneWidget);
    expect(find.bySemanticsLabel('sayac = 3, değişti'), findsOneWidget);

    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.bySemanticsLabel('sayac = 5, değişti'), findsOneWidget);

    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.bySemanticsLabel('sayac = 5'), findsOneWidget, reason: 'unchanged values are not marked');
    expect(find.text('5'), findsWidgets);

    await tester.tap(find.text('Geri'));
    await tester.pump();
    expect(find.text('Adım 2 / 3'), findsOneWidget);

    await tester.tap(find.text('Başa dön'));
    await tester.pump();
    expect(find.text('Adım 0 / 3'), findsOneWidget);
  });

  testWidgets('the highlight spans the code panel, even on a short line', (tester) async {
    await pump(tester, _counter);
    // Line numbers 6 (the long printf) and 8 (a lone brace): every line's
    // row is as wide as the panel, so the highlight never stops mid-panel.
    double rowWidth(String n) => tester.getSize(find.ancestor(of: find.text(n), matching: find.byType(Container)).first).width;
    expect(rowWidth('8'), rowWidth('6'));
    expect(rowWidth('8'), greaterThan(300));
  });

  testWidgets('output accumulates step by step', (tester) async {
    await pump(tester, _counter);
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.text('İleri'));
    }
    await tester.pump();
    expect(find.text('5'), findsWidgets);
    expect(find.text('5\n'), findsNothing);
    await tester.tap(find.text('İleri'));
    await tester.pump();
    // The output box shows "5" once the printf step ran.
    final output = tester.widgetList<Text>(find.byType(Text)).where((t) => t.style?.fontFamily == 'monospace' && t.data == '5');
    expect(output, isNotEmpty);
  });

  testWidgets('a call stack shows each function\'s variables', (tester) async {
    await pump(tester, _call);
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.text('main()'), findsOneWidget);
    expect(find.text('kare()'), findsOneWidget);
    expect(find.bySemanticsLabel('n = 4, değişti'), findsOneWidget);
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.text('kare()'), findsNothing, reason: 'one frame: no function headers');
    expect(find.bySemanticsLabel('s = 16, değişti'), findsOneWidget);
  });

  testWidgets('Play is hidden with reduced motion', (tester) async {
    await pump(tester, _counter);
    expect(find.text('Oynat'), findsNothing);
  });

  testWidgets('Play steps on its own and stops at the end', (tester) async {
    await pump(tester, _counter, reduceMotion: false);
    await tester.tap(find.text('Oynat'));
    await tester.pump();
    expect(find.text('Duraklat'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1300 * 4));
    await tester.pump();
    expect(find.text('Adım 3 / 3'), findsOneWidget);
    expect(find.text('Oynat'), findsOneWidget);
  });

  testWidgets('fits on a phone with large text', (tester) async {
    await pump(tester, _counter, size: const Size(390, 844));
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('says it was tried once the last step is reached', (tester) async {
    var tried = 0;
    await pump(tester, _counter, onTried: () => tried++);
    await tester.tap(find.text('İleri'));
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(tried, 0);
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(tried, 1);
  });

  testWidgets('a file pane shows what the program wrote, step by step', (tester) async {
    const files = TraceBlock(
      code: 'int main() {\n    FILE *f = fopen("sonuc.txt", "w");\n    fprintf(f, "42\\n");\n    fclose(f);\n}',
      steps: [
        TraceStep(line: 2, frames: [TraceFrame(fn: 'main')], files: {'sonuc.txt': ''}),
        TraceStep(line: 3, frames: [TraceFrame(fn: 'main')], files: {'sonuc.txt': '42\n'}),
        TraceStep(line: 4, frames: [TraceFrame(fn: 'main')], files: {'sonuc.txt': '42\n'}),
      ],
    );
    await pump(tester, files);
    expect(find.text('DOSYALAR'), findsOneWidget);
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.bySemanticsLabel('sonuc.txt: (boş), değişti'), findsOneWidget);
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.bySemanticsLabel('sonuc.txt: 42\n, değişti'), findsOneWidget);
    await tester.tap(find.text('İleri'));
    await tester.pump();
    expect(find.bySemanticsLabel('sonuc.txt: 42\n'), findsOneWidget);
  });
}
