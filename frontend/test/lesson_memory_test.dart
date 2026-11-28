import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_memory.dart';
import 'package:frontend/widgets/lesson_trace.dart';

const _yas = TraceBlock(
  code: '#include <stdio.h>\n\nint main() {\n    int yas = 20;\n    yas = 21;\n}',
  steps: [
    TraceStep(line: 4, frames: [
      TraceFrame(fn: 'main', boxes: [MemBox(name: 'yas', addr: '0x10', type: 'int', size: 4, value: '20')]),
    ]),
    TraceStep(line: 5, frames: [
      TraceFrame(fn: 'main', boxes: [MemBox(name: 'yas', addr: '0x10', type: 'int', size: 4, value: '21')]),
    ]),
  ],
);

// swap(&x, &y): pointers in one frame pointing into another.
const _swap = TraceBlock(
  code: 'void swap(int *a, int *b) {\n    int t = *a;\n}\n\nint main() {\n    int x = 1, y = 2;\n    swap(&x, &y);\n}',
  steps: [
    TraceStep(line: 6, frames: [
      TraceFrame(fn: 'main', boxes: [MemBox(name: 'x', addr: '0x10', value: '1'), MemBox(name: 'y', addr: '0x14', value: '2')]),
    ]),
    TraceStep(line: 2, frames: [
      TraceFrame(fn: 'main', boxes: [MemBox(name: 'x', addr: '0x10', value: '1'), MemBox(name: 'y', addr: '0x14', value: '2')]),
      TraceFrame(fn: 'swap', boxes: [
        MemBox(name: 'a', addr: '0x30', type: 'int *', points: 'x'),
        MemBox(name: 'b', addr: '0x38', type: 'int *', points: 'y'),
        MemBox(name: 't', addr: '0x40', value: '1'),
      ]),
    ]),
  ],
);

// An array, ptr++, a string and a struct.
const _array = TraceBlock(
  code: 'int main() {\n    int a[3] = {1, 2, 3};\n    int *p = a;\n    p++;\n}',
  steps: [
    TraceStep(line: 3, frames: [
      TraceFrame(fn: 'main', boxes: [
        MemBox(name: 'a', addr: '0x20', type: 'int[3]', size: 4, cells: ['1', '2', '3']),
        MemBox(name: 'p', addr: '0x2c', type: 'int *', points: 'a[0]'),
        MemBox(name: 's', addr: '0x40', chars: 'Al'),
        MemBox(name: 'o', addr: '0x50', type: 'struct ogrenci', fields: {'yas': '20', 'not': '85'}),
      ]),
    ]),
    TraceStep(line: 4, frames: [
      TraceFrame(fn: 'main', boxes: [
        MemBox(name: 'a', addr: '0x20', type: 'int[3]', size: 4, cells: ['1', '2', '3']),
        MemBox(name: 'p', addr: '0x2c', type: 'int *', points: 'a[1]'),
        MemBox(name: 's', addr: '0x40', chars: 'Al'),
        MemBox(name: 'o', addr: '0x50', type: 'struct ogrenci', fields: {'yas': '21', 'not': '85'}),
      ]),
    ]),
  ],
);

// malloc, free and a pointer left behind.
const _heap = TraceBlock(
  code: 'int main() {\n    int *p = malloc(8);\n    free(p);\n    p = NULL;\n}',
  steps: [
    TraceStep(
      line: 2,
      frames: [
        TraceFrame(fn: 'main', boxes: [MemBox(name: 'p', addr: '0x10', type: 'int *', points: '#1')]),
      ],
      heap: [MemBox(name: '#1', addr: '0x80', type: 'int[2]', cells: ['?', '?'])],
    ),
    TraceStep(
      line: 3,
      frames: [
        TraceFrame(fn: 'main', boxes: [MemBox(name: 'p', addr: '0x10', type: 'int *', points: '#1')]),
      ],
      heap: [MemBox(name: '#1', addr: '0x80', type: 'int[2]', cells: ['?', '?'], freed: true)],
    ),
    TraceStep(
      line: 4,
      frames: [
        TraceFrame(fn: 'main', boxes: [MemBox(name: 'p', addr: '0x10', type: 'int *', points: 'NULL')]),
      ],
      heap: [MemBox(name: '#1', addr: '0x80', type: 'int[2]', cells: ['?', '?'], freed: true)],
    ),
  ],
);

Future<void> pump(WidgetTester tester, TraceBlock block,
    {Size size = const Size(1100, 1000), bool calm = false, double textScale = 1}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final prefs = PreferencesController()..setForTest(AppPreferences.fromMap({'calmVisuals': calm}));
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: prefs,
      child: MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: true, textScaler: TextScaler.linear(textScale)),
        child: Scaffold(body: SingleChildScrollView(child: LessonTrace(block))),
      ),
    ),
  ));
}

Future<void> next(WidgetTester tester) async {
  await tester.ensureVisible(find.text('İleri'));
  await tester.tap(find.text('İleri'));
  await tester.pump();
  await tester.pump(); // arrows are measured after layout
}

MemoryArrowPainter? arrows(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.descendant(of: find.byType(LessonMemory), matching: find.byType(CustomPaint)))
    .map((p) => p.painter)
    .whereType<MemoryArrowPainter>()
    .firstOrNull;

void main() {
  testWidgets('memory takes the variables\' place; a box has its name, type, size and address', (tester) async {
    await pump(tester, _yas);
    expect(find.text('BELLEK'), findsOneWidget);
    expect(find.text('DEĞİŞKENLER'), findsNothing);
    expect(find.text('Henüz bellekte bir şey yok.'), findsOneWidget);

    await next(tester);
    expect(find.bySemanticsLabel('yas = 20, int, adres 0x10, değişti'), findsOneWidget);
    expect(find.text('int · 4 bayt'), findsOneWidget);
    expect(find.text('0x10'), findsOneWidget);
    expect(find.text('Adresler kısaltıldı; gerçek adresler daha uzundur.'), findsOneWidget);
    // Boxes are only as wide as their value, so they sit side by side.
    expect(tester.getSize(find.ancestor(of: find.text('20'), matching: find.byType(Container)).first).width, lessThan(80));

    await next(tester);
    expect(find.bySemanticsLabel('yas = 21, int, adres 0x10, değişti'), findsOneWidget);
  });

  testWidgets('pointers into another frame: the address, "→ x", an arrow and words for screen readers', (tester) async {
    await pump(tester, _swap);
    await next(tester);
    await next(tester);
    expect(find.text('main()'), findsOneWidget);
    expect(find.text('swap()'), findsOneWidget);
    expect(find.text('→ x'), findsOneWidget);
    expect(find.text('→ y'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^a şunu gösteriyor: x, int \*, adres 0x30')), findsOneWidget);
    // The pointer holds x's address.
    expect(find.text('0x10'), findsNWidgets(2), reason: 'x\'s own address and a\'s value');
    expect(arrows(tester)!.arrows, hasLength(2));
    expect(tester.getTopLeft(find.text('y')).dy, tester.getTopLeft(find.text('x')).dy, reason: 'x and y in one row');
    expect(tester.takeException(), isNull);
  });

  testWidgets('ptr++ moves to the next cell; strings end in \\0; struct fields', (tester) async {
    await pump(tester, _array);
    await next(tester);
    expect(find.text('0x20'), findsNWidgets(3), reason: 'a, a[0] and p, which points at a[0]');
    expect(find.text("'\\0'"), findsOneWidget);
    expect(find.text('.yas'), findsOneWidget);
    expect(find.text('int[3] · 3 × 4 bayt'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^s = "Al"')), findsOneWidget);

    await next(tester);
    expect(find.text('→ a[1]'), findsOneWidget);
    expect(find.text('0x24'), findsNWidgets(2), reason: 'a[1]\'s address and p\'s value');
    expect(find.bySemanticsLabel(RegExp(r'^p şunu gösteriyor: a\[1\].*değişti')), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^o = \{yas = 21, not = 85\}.*değişti')), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^a = \[1, 2, 3\], int\[3\], adres 0x20$')), findsOneWidget,
        reason: 'the array did not change');
  });

  testWidgets('the heap: a freed block, a pointer left pointing at it, then NULL', (tester) async {
    await pump(tester, _heap);
    await next(tester);
    expect(find.text('Stack (yerel değişkenler)'), findsOneWidget);
    expect(find.text('Heap (malloc ile ayrılan)'), findsOneWidget);
    expect(find.text('→ #1'), findsOneWidget);
    // A pointer to a whole block lands on its first cell, [0].
    final origin = tester.getTopLeft(find.descendant(of: find.byType(LessonMemory), matching: find.byType(CustomPaint)).first);
    final tip = arrows(tester)!.arrows.single.$2 + origin;
    expect((tip.dx - tester.getCenter(find.text('[0]')).dx).abs(), lessThan(2));

    await next(tester);
    expect(find.text('→ #1 (serbest bırakıldı)'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('serbest bırakılmış bir bloğu gösteriyor')), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^#1 = .*serbest bırakıldı$')), findsOneWidget);
    expect(arrows(tester)!.arrows.single.$3, isTrue, reason: 'the arrow is marked as dangling');

    await next(tester);
    expect(find.text('→ NULL'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^p hiçbir yeri göstermiyor \(NULL\)')), findsOneWidget);
    expect(arrows(tester)!.arrows, isEmpty);
  });

  testWidgets('Sakin Mod: no arrows, the words stay', (tester) async {
    await pump(tester, _swap, calm: true);
    await next(tester);
    await next(tester);
    expect(arrows(tester), isNull);
    expect(find.text('→ x'), findsOneWidget);
  });

  testWidgets('fits on a phone with large text', (tester) async {
    for (final block in [_swap, _array, _heap]) {
      await pump(tester, block, size: const Size(390, 844), textScale: 1.6);
      await next(tester);
      await next(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('Adım 2 / ${block.steps.length}'), findsOneWidget);
    }
  });
}
