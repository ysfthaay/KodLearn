// Final check for the lessons (docs/lessons-plan.md, Phase 12): every
// widget built in Phases 6–10 in English and German, on a desktop and on a
// phone with large text: no Turkish left in the labels, nothing overflows.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/logic/review_deck.dart';
import 'package:frontend/pages/review_page.dart';
import 'package:frontend/services/code_runner.dart';
import 'package:frontend/services/review_store.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_parsons.dart';
import 'package:frontend/widgets/lesson_player.dart';
import 'package:frontend/widgets/lesson_playgrounds.dart';
import 'package:frontend/widgets/lesson_trace.dart';

final _turkishOnly = RegExp('[ğışĞİŞ]');

class _NoRunner implements CodeRunner {
  @override
  Stream<RunEvent> run(String code) => Stream.fromIterable(const [RunDone(null)]);
  @override
  void sendInput(String line) {}
  @override
  void stop() {}
  @override
  void dispose() {}
}

class _Store implements ReviewStore {
  @override
  Future<({List<String> finished, Map<String, ReviewEntry> deck})> load() async =>
      (finished: const ['ch1-t1'], deck: const <String, ReviewEntry>{});
  @override
  Future<void> save(String id, ReviewEntry entry) async {}
}

// Content in ASCII, so only the app's own labels could be Turkish.
const _memory = TraceBlock(
  code: 'int main() {\n    int x = 5;\n    int *p = &x;\n}',
  steps: [
    TraceStep(line: 2, frames: [TraceFrame(fn: 'main', boxes: [MemBox(name: 'x', addr: '0x10', type: 'int', size: 4, value: '5')])]),
    TraceStep(
      line: 3,
      frames: [
        TraceFrame(fn: 'main', boxes: [
          MemBox(name: 'x', addr: '0x10', type: 'int', size: 4, value: '5'),
          MemBox(name: 'p', addr: '0x18', type: 'int *', points: 'x'),
        ]),
      ],
      heap: [MemBox(name: '#1', addr: '0x80', type: 'int[2]', cells: ['1', '2'], freed: true)],
      files: {'out.txt': 'hello\n'},
    ),
  ],
);

final _widgets = <String, Widget Function()>{
  'printf bench': () => const LessonPrintfBench(PrintfBenchBlock(['%d', '%-8.2f', '%10s', '%c', '%%'])),
  'loop sliders': () => const LessonLoopSlider(LoopSliderBlock(variable: 'counter', start: 0, end: 10, step: 3, op: '!=')),
  'if/else flow': () => const LessonIfFlow(
        IfFlowBlock(variable: 'grade', min: 0, max: 100, value: 64, branches: [IfBranch('>= 85', 'A'), IfBranch('>= 70', 'B')], otherwise: 'C'),
      ),
  'precedence': () => const LessonPrecedence(PrecedenceBlock(['(10 - 4) * 3 % 5 + 2 < 8'])),
  'struct layout': () => const LessonStructLayout(
        StructLayoutBlock(name: 'record', fields: [StructField('char', 'letter'), StructField('double', 'average'), StructField('int', 'age')]),
      ),
  'parsons': () => const LessonParsons(ParsonsBlock(
        lines: ['int main() {', '    for (int i = 0; i < 3; i++) {', '        printf("%d", i);', '    }', '}'],
        distractors: ['    i++;'],
        indent: true,
      )),
  'trace with memory and files': () => const LessonTrace(_memory),
  'review page': () => ReviewStoreScope(store: _Store(), child: ReviewPage(today: DateTime(2026, 11, 28))),
};

void main() {
  for (final lang in ['en', 'de']) {
    for (final (name, size, scale) in [('desktop', const Size(1300, 1000), 1.0), ('phone, large text', const Size(390, 844), 1.3)]) {
      testWidgets('$lang, $name: no Turkish labels, nothing overflows', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        contentLanguage = lang;
        addTearDown(() => contentLanguage = 'tr');
        for (final MapEntry(key: widget, value: build) in _widgets.entries) {
          await tester.pumpWidget(MaterialApp(
            locale: Locale(lang),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: PreferencesScope(
              controller: PreferencesController(),
              child: CodeRunnerScope(
                create: _NoRunner.new,
                child: MediaQuery(
                  data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale), disableAnimations: true),
                  child: widget == 'review page' ? build() : Scaffold(body: SingleChildScrollView(child: build())),
                ),
              ),
            ),
          ));
          await tester.pumpAndSettle();
          // Step into the trace so the memory, heap and file panes show.
          if (widget.startsWith('trace')) {
            for (var i = 0; i < 2; i++) {
              await tester.ensureVisible(find.byIcon(Icons.arrow_forward_rounded));
              await tester.tap(find.byIcon(Icons.arrow_forward_rounded));
              await tester.pumpAndSettle();
            }
          }
          expect(tester.takeException(), isNull, reason: '$widget overflows');
          final texts = [
            for (final t in tester.widgetList<Text>(find.byType(Text))) t.data ?? t.textSpan?.toPlainText() ?? '',
            for (final t in tester.widgetList<RichText>(find.byType(RichText))) t.text.toPlainText(),
          ];
          final turkish = texts.where(_turkishOnly.hasMatch).toList();
          expect(turkish, isEmpty, reason: '$widget shows Turkish in $lang: $turkish');
        }
      });
    }

    testWidgets('$lang: the "almost there" card is translated', (tester) async {
      contentLanguage = lang;
      addTearDown(() => contentLanguage = 'tr');
      final lesson = lessonFor('ch1-t1', lang)!;
      await tester.pumpWidget(MaterialApp(
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PreferencesScope(
          controller: PreferencesController(),
          child: Scaffold(
            body: SingleChildScrollView(
              child: LessonPlayer(topicId: 'ch1-t1', lesson: lesson, initialCard: lesson.cards.length - 1, onFinished: () async => null),
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.text(lang == 'en' ? 'Finish lesson' : 'Lektion abschließen'));
      await tester.pumpAndSettle();
      expect(find.text(lang == 'en' ? 'Almost there!' : 'Fast geschafft!'), findsOneWidget);
      final texts = [for (final t in tester.widgetList<Text>(find.byType(Text))) t.data ?? ''];
      expect(texts.where(_turkishOnly.hasMatch), isEmpty);
    });
  }
}
