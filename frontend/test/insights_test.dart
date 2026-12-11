// Card insights (docs/next-steps-plan.md, Phase 3).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/services/insights.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/insights_consent.dart';
import 'package:frontend/widgets/lesson_player.dart';

final _turkishOnly = RegExp('[ğışĞİŞ]');

const _lesson = Lesson(cards: [
  LessonCard(title: 'Soru', blocks: [
    QuizBlock(question: 'C hızlı mı?', options: [
      QuizOption(text: 'Evet', correct: true, why: 'Donanıma yakın.'),
      QuizOption(text: 'Hayır', correct: false, why: 'Aslında hızlı.'),
    ]),
  ]),
  LessonCard(title: 'Boşluk', blocks: [
    FillGapBlock(code: 'int ___ = 1;', answers: [['x']], hints: ['Bir isim.']),
  ]),
  LessonCard(title: 'Son', blocks: [TextBlock('Bitti.')]),
]);

/// Sends nothing; keeps what would have been sent.
class _Sent {
  final batches = <List<Map<String, Object>>>[];
  late final reporter = InsightsReporter(send: (items) async => batches.add(items), delay: const Duration(days: 1));

  Map<String, int> get counts => {
        for (final b in batches)
          for (final i in b) '${i['card']}:${i['event']}': i['n'] as int,
      };
}

PreferencesController _prefs(String share) =>
    PreferencesController()..setForTest(AppPreferences.defaults.withValue('shareInsights', share));

Future<void> _pumpLesson(WidgetTester tester, _Sent sent, {String share = 'yes'}) async {
  tester.view.physicalSize = const Size(1200, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: _prefs(share),
      child: InsightsScope(
        reporter: sent.reporter,
        child: const Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t1', lesson: _lesson))),
      ),
    ),
  ));
  await tester.pumpAndSettle();
}

void main() {
  test('counts wait and go as one batch', () async {
    final sent = _Sent();
    sent.reporter
      ..count('ch1-t1', 0, 'opened')
      ..count('ch1-t1', 0, 'opened')
      ..count('ch1-t1', 2, 'skipped');
    expect(sent.batches, isEmpty);
    await sent.reporter.flush();
    expect(sent.batches, [
      [
        {'topicId': 'ch1-t1', 'card': 0, 'event': 'opened', 'n': 2},
        {'topicId': 'ch1-t1', 'card': 2, 'event': 'skipped', 'n': 1},
      ],
    ]);
    await sent.reporter.flush();
    expect(sent.batches.length, 1, reason: 'nothing new, nothing sent');
  });

  test('a failed send is dropped quietly', () async {
    final reporter = InsightsReporter(send: (_) async => throw Exception('offline'));
    reporter.count('ch1-t1', 0, 'opened');
    await reporter.flush();
  });

  test('time on a card is only ever a coarse bucket', () {
    expect(
      [3, 12, 90, 600].map((s) => timeBucket(Duration(seconds: s))),
      ['t10', 't30', 't120', 'tlong'],
    );
  });

  testWidgets('a lesson counts opening, the first answer, a hint, skipping and time', (tester) async {
    final sent = _Sent();
    await _pumpLesson(tester, sent);
    await tester.tap(find.text('Hayır'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Evet')); // a second answer doesn't count
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sonraki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('İpucu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sonraki')); // the gap was never checked
    await tester.pumpAndSettle();
    await sent.reporter.flush();
    expect(sent.counts, {
      '0:opened': 1,
      '0:wrong': 1,
      '0:t10': 1,
      '1:opened': 1,
      '1:hint': 1,
      '1:t10': 1,
      '1:skipped': 1,
      '2:opened': 1,
    });
  });

  for (final share in ['ask', 'no']) {
    testWidgets('nothing is counted while the answer is "$share"', (tester) async {
      final sent = _Sent();
      await _pumpLesson(tester, sent, share: share);
      await tester.tap(find.text('Hayır'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sonraki'));
      await tester.pumpAndSettle();
      await sent.reporter.flush();
      expect(sent.batches, isEmpty);
    });
  }

  for (final (button, value) in [('Evet, paylaş', 'yes'), ('Paylaşma', 'no')]) {
    testWidgets('the one question saves "$value"', (tester) async {
      final prefs = _prefs('ask');
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('tr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PreferencesScope(
          controller: prefs,
          child: Builder(
            builder: (context) => Scaffold(body: TextButton(onPressed: () => askToShareInsights(context), child: const Text('go'))),
          ),
        ),
      ));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(5, 5)); // tapping outside doesn't answer
      await tester.pumpAndSettle();
      expect(find.text(button), findsOneWidget);
      await tester.tap(find.text(button));
      await tester.pumpAndSettle();
      expect(prefs.prefs.shareInsights, value);
    });
  }

  for (final lang in ['tr', 'en', 'de']) {
    testWidgets('$lang, phone with large text: the question fits and is translated', (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PreferencesScope(
          controller: _prefs('ask'),
          child: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.3)),
              child: Scaffold(body: TextButton(onPressed: () => askToShareInsights(context), child: const Text('go'))),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      if (lang != 'tr') {
        final texts = [for (final t in tester.widgetList<Text>(find.byType(Text))) t.data ?? ''];
        expect(texts.where(_turkishOnly.hasMatch), isEmpty);
      }
    });
  }
}
