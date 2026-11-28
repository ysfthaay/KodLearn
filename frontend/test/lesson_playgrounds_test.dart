import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/logic/c_expr.dart';
import 'package:frontend/logic/struct_layout.dart';
import 'package:frontend/services/code_runner.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_playgrounds.dart';

class ScriptRunner implements CodeRunner {
  final List<RunEvent> Function(String code) script;
  final List<String> runs = [];
  ScriptRunner(this.script);
  @override
  Stream<RunEvent> run(String code) {
    runs.add(code);
    return Stream.fromIterable(script(code));
  }

  @override
  void sendInput(String line) {}
  @override
  void stop() {}
  @override
  void dispose() {}
}

Future<void> pump(WidgetTester tester, Widget child, {CodeRunner? runner, Size size = const Size(1000, 1200), double scale = 1}) async {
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
        create: () => runner ?? ScriptRunner((_) => const [RunDone(null)]),
        child: MediaQuery(
          data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale), disableAnimations: true),
          child: Scaffold(body: SingleChildScrollView(child: child)),
        ),
      ),
    ),
  ));
}

void main() {
  group('logic (values checked against gcc by backend/test/playgrounds.test.js)', () {
    test('expressions evaluate like C', () {
      const cases = [
        ('2 + 3 * 4', 14), ('(2 + 3) * 4', 20), ('10 - 4 - 3', 3), ('7 / 2 * 2', 6), ('-7 / 2', -3), ('-7 % 3', -1),
        ('7 % -3', 1), ('1 + 2 < 4 == 1', 1), ('2 * (3 + (4 - 1)) % 5', 2), ('10 % 3 + 1', 2), ('1 + 2 < 4', 1),
      ];
      for (final (text, value) in cases) {
        expect(ParsedExpr.parse(text)!.value, value, reason: text);
      }
      expect(ParsedExpr.parse('2 +'), isNull);
      expect(ParsedExpr.parse('2 ^ 3'), isNull);
      expect(ParsedExpr.parse('5 / (2 - 2)')!.divisionByZero, isTrue);
    });

    test('steps go in C\'s order, with the reason', () {
      final e = ParsedExpr.parse('2 + 3 * 4')!;
      expect(e.render(0), ('2 + 3 * 4', 4, 9));
      expect(e.reasonFor(0), ExprReason.multiply);
      expect(e.render(1).$1, '2 + 12');
      expect(e.render(2).$1, '14');
      expect(ParsedExpr.parse('10 - 4 - 3')!.reasonFor(0), ExprReason.leftToRight);
      expect(ParsedExpr.parse('(2 + 3) * 4')!.reasonFor(0), ExprReason.parentheses);
    });

    test('struct layouts', () {
      const cases = [
        ([('char', 'x'), ('int', 'y'), ('char', 'z')], [0, 4, 8], 12),
        ([('int', 'y'), ('char', 'x'), ('char', 'z')], [0, 4, 5], 8),
        ([('char', 'x'), ('double', 'd')], [0, 8], 16),
        ([('char[10]', 'ad'), ('int', 'yas'), ('char *', 'p'), ('short', 's')], [0, 12, 16, 24], 32),
      ];
      for (final (fields, offsets, size) in cases) {
        final layout = StructLayout.of(fields);
        expect(layout.fields.map((f) => f.offset), offsets);
        expect(layout.size, size);
      }
      expect(StructLayout.of([('char', 'x'), ('int', 'y'), ('char', 'z')]).padding, 6);
    });
  });

  group('printf bench', () {
    testWidgets('shows the output cell by cell, explains the format, and checks with a real run', (tester) async {
      final runner = ScriptRunner((_) => const [RunStarted(), RunOutput('[   42]\n'), RunDone(0)]);
      await pump(tester, const LessonPrintfBench(PrintfBenchBlock(['%d', '%5d', '%.2f'])), runner: runner);
      expect(find.bySemanticsLabel(RegExp(r': \[42\]$')), findsOneWidget);
      await tester.tap(find.text('%5d'));
      await tester.pump();
      expect(find.bySemanticsLabel(RegExp(r': \[   42\]$')), findsOneWidget);
      expect(find.text('%5d: en az 5 karakter, sağa yaslı'), findsOneWidget);
      expect(find.text('·'), findsNWidgets(3));

      await tester.tap(find.text('Gerçek çalıştırmayla kontrol et'));
      await tester.pumpAndSettle();
      expect(runner.runs.single, contains('printf("[%5d]\\n", 42);'));
      expect(find.text('Gerçek program da aynısını yazdı.'), findsOneWidget);
    });

    testWidgets('the value field follows the format; a bad value says what to type', (tester) async {
      await pump(tester, const LessonPrintfBench(PrintfBenchBlock(['%.2f'])));
      expect(find.bySemanticsLabel(RegExp(r': \[3\.14\]$')), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'abc');
      await tester.pump();
      expect(find.text('Bir sayı yaz (örneğin 3.14).'), findsOneWidget);
    });
  });

  group('loop sliders', () {
    testWidgets('lists every round and the value after the loop; changes follow the steppers', (tester) async {
      await pump(tester, const LessonLoopSlider(LoopSliderBlock(variable: 'i', start: 0, end: 3, step: 1, op: '<')));
      expect(find.text('3 tur'), findsOneWidget);
      expect(find.text('i = 2'), findsOneWidget);
      expect(find.text('Döngüden sonra i = 3'), findsOneWidget);
      await tester.tap(find.byTooltip('Bitiş artır'));
      await tester.pump();
      expect(find.text('4 tur'), findsOneWidget);
      await tester.tap(find.text('>'));
      await tester.pump();
      expect(find.text('Koşul en baştan yanlış: döngü hiç çalışmaz.'), findsOneWidget);
      // i != 4 with i += 3: 0, 3, 6 … never 4.
      await tester.tap(find.text('!='));
      await tester.pump();
      await tester.tap(find.byTooltip('Adım artır'));
      await tester.pump();
      await tester.tap(find.byTooltip('Adım artır'));
      await tester.pump();
      expect(find.text('50 turdan sonra durdurduk: bu döngü çok uzun ya da hiç bitmiyor.'), findsOneWidget);
    });
  });

  group('if / else flow', () {
    const grade = IfFlowBlock(
      variable: 'not',
      min: 0,
      max: 100,
      value: 75,
      branches: [IfBranch('>= 90', 'AA'), IfBranch('>= 70', 'BB')],
      otherwise: 'FF',
    );

    testWidgets('lights the path a value takes', (tester) async {
      await pump(tester, const LessonIfFlow(grade));
      expect(find.text('not = 75 olduğunda program BB yazar.'), findsOneWidget);
      expect(find.text('hayır ↓'), findsOneWidget);
      expect(find.text('evet → BB'), findsOneWidget);
      for (var i = 0; i < 6; i++) {
        await tester.tap(find.byTooltip('not değeri azalt'));
        await tester.pump();
      }
      expect(find.text('not = 69 olduğunda program FF yazar.'), findsOneWidget);
    });

    test('conditions with %', () {
      const even = IfFlowBlock(variable: 'n', min: 0, max: 9, value: 4, branches: [IfBranch('% 2 == 0', 'cift')], otherwise: 'tek');
      expect(even.branches.single.cond, '% 2 == 0');
    });
  });

  group('operator precedence', () {
    testWidgets('steps through, says why, and ends with the result', (tester) async {
      await pump(tester, const LessonPrecedence(PrecedenceBlock(['2 + 3 * 4', '(2 + 3) * 4'])));
      expect(find.text('* / % işlemleri + ve - işlemlerinden önce yapılır.'), findsOneWidget);
      await tester.tap(find.text('İleri'));
      await tester.pump();
      await tester.tap(find.text('İleri'));
      await tester.pump();
      expect(find.text('Sonuç: 14'), findsOneWidget);
      await tester.tap(find.text('(2 + 3) * 4'));
      await tester.pump();
      expect(find.text('Parantez içi önce hesaplanır.'), findsOneWidget);
    });

    testWidgets('your own expression; a bad one or division by zero is explained', (tester) async {
      await pump(tester, const LessonPrecedence(PrecedenceBlock(['1 + 1'])));
      await tester.enterText(find.byType(TextField), '2 +');
      await tester.pump();
      expect(find.textContaining('Bu ifadeyi okuyamadım.'), findsOneWidget);
      await tester.enterText(find.byType(TextField), '8 / (2 - 2)');
      await tester.pump();
      await tester.tap(find.text('İleri'));
      await tester.pump();
      expect(find.text('Sıfıra bölme: C\'de bu bir hata.'), findsOneWidget);
    });
  });

  group('struct layout', () {
    const block = StructLayoutBlock(name: 'ogrenci', fields: [StructField('char', 'harf'), StructField('int', 'yas'), StructField('char', 'sinif')]);

    testWidgets('shows sizeof and padding; moving a field changes them; a real run agrees', (tester) async {
      final runner = ScriptRunner((code) => code.contains('char harf;\n    char sinif;')
          ? const [RunStarted(), RunOutput('0\n1\n4\n8\n'), RunDone(0)]
          : const [RunStarted(), RunOutput('0\n4\n8\n12\n'), RunDone(0)]);
      await pump(tester, const LessonStructLayout(block), runner: runner);
      expect(find.textContaining('sizeof(struct ogrenci) = 12 bayt'), findsOneWidget);
      expect(find.textContaining('6 bayt boşluk'), findsOneWidget);
      await tester.tap(find.byTooltip('sinif alanını yukarı taşı'));
      await tester.pump();
      expect(find.textContaining('sizeof(struct ogrenci) = 8 bayt'), findsOneWidget);
      await tester.tap(find.text('Gerçek çalıştırmayla kontrol et'));
      await tester.pumpAndSettle();
      expect(find.text('Gerçek derleyici de aynı düzeni verdi: sizeof = 8.'), findsOneWidget);
    });
  });

  testWidgets('every playground fits on a phone with large text', (tester) async {
    for (final w in <Widget>[
      const LessonPrintfBench(PrintfBenchBlock(['%d', '%5d', '%-5d', '%05d', '%.2f', '%8.3f', '%c', '%s', '%10s'])),
      const LessonLoopSlider(LoopSliderBlock(variable: 'sayac', start: 0, end: 10, step: 2, op: '<=')),
      const LessonIfFlow(IfFlowBlock(variable: 'sicaklik', min: -10, max: 40, value: 25, branches: [IfBranch('>= 30', 'cok sicak'), IfBranch('>= 20', 'ilik')], otherwise: 'soguk')),
      const LessonPrecedence(PrecedenceBlock(['2 * (3 + (4 - 1)) % 5'])),
      const LessonStructLayout(StructLayoutBlock(name: 'kayit', fields: [StructField('char[10]', 'ad'), StructField('double', 'ortalama'), StructField('char', 'harf')])),
    ]) {
      await pump(tester, w, size: const Size(390, 844), scale: 1.6);
      expect(tester.takeException(), isNull, reason: '$w');
    }
  });
}
