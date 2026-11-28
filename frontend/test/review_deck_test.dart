import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/data/problems.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/logic/review_deck.dart';
import 'package:frontend/pages/review_page.dart';
import 'package:frontend/services/review_store.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/focus_widgets.dart';

class MemoryStore implements ReviewStore {
  final List<String> finished;
  final Map<String, ReviewEntry> deck;
  final saved = <String, ReviewEntry>{};
  MemoryStore(this.finished, [Map<String, ReviewEntry>? deck]) : deck = deck ?? {};

  @override
  Future<({List<String> finished, Map<String, ReviewEntry> deck})> load() async => (finished: finished, deck: Map.of(deck));

  @override
  Future<void> save(String id, ReviewEntry entry) async {
    saved[id] = entry;
    deck[id] = entry;
  }
}

final _today = DateTime(2026, 11, 28);

void main() {
  group('scheduling', () {
    test('right answers move along 1, 3, 7, then 14 days; a wrong one comes back tomorrow', () {
      ReviewEntry? e;
      final gaps = <int>[];
      for (var i = 0; i < 5; i++) {
        e = nextEntry(e, right: true, today: _today);
        gaps.add(e.due.difference(_today).inDays);
      }
      expect(gaps, [1, 3, 7, 14, 14]);
      final wrong = nextEntry(e, right: false, today: _today);
      expect(wrong.due, DateTime(2026, 11, 29));
      expect(wrong.streak, 0);
    });

    test('due: seen cards whose day has come first, then new ones; at most five', () {
      const block = QuizBlock(question: 'q', options: [QuizOption(text: 'a', correct: true, why: 'w')]);
      const card = LessonCard(title: 'c', blocks: [block, block, block, block, block, block, block]);
      final items = reviewItems(['x'], lessonOf: (_) => const Lesson(cards: [card]));
      expect(items, hasLength(7));
      final deck = {
        items[0].id: ReviewEntry(1, DateTime(2026, 12, 5)), // not yet
        items[1].id: ReviewEntry(2, DateTime(2026, 11, 27)),
        items[2].id: ReviewEntry(0, DateTime(2026, 11, 20)),
      };
      final due = dueItems(items, deck, _today);
      expect(due.map((i) => i.id), [items[2].id, items[1].id, items[3].id, items[4].id, items[5].id]);
    });

    test('the stored deck survives a round trip and ignores bad entries', () {
      final entry = ReviewEntry(2, DateTime(2026, 12, 1));
      final deck = parseDeck({'a_1_2': entry.toMap(), 'bad': {'s': 'x'}, 'worse': 3});
      expect(deck.keys, ['a_1_2']);
      expect(deck['a_1_2']!.due, entry.due);
      expect(deck['a_1_2']!.streak, 2);
    });

    test('finishing a lesson adds its cards, due tomorrow, keeping ones already there', () async {
      final store = MemoryStore([], {'ch1-t1_3_2': ReviewEntry(3, DateTime(2026, 12, 20))});
      await addLessonToReviewDeck(store, 'ch1-t1', today: _today);
      expect(store.saved.keys, isNot(contains('ch1-t1_3_2')));
      expect(store.saved.values.map((e) => e.due).toSet(), {DateTime(2026, 11, 29)});
      expect(store.saved, isNotEmpty);
    });
  });

  group('review page', () {
    Future<MemoryStore> pump(WidgetTester tester, MemoryStore store) async {
      tester.view.physicalSize = const Size(1200, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('tr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PreferencesScope(
          controller: PreferencesController(),
          child: ReviewStoreScope(store: store, child: ReviewPage(today: _today)),
        ),
      ));
      await tester.pumpAndSettle();
      return store;
    }

    testWidgets('one card at a time; the first answer counts; skipping saves nothing', (tester) async {
      final store = await pump(tester, MemoryStore(['ch1-t1']));
      // ch1-t1: a quiz (card 4), a predict (card 5), a fill-the-gap (card 7).
      expect(find.textContaining('C Dilini Tanıyalım · '), findsOneWidget);
      final next = find.widgetWithText(FilledButton, 'Sonraki');
      expect(tester.widget<FilledButton>(next).onPressed, isNull, reason: 'answer or skip first');

      await tester.tap(find.text('Programı bitirir.'));
      await tester.pump();
      await tester.tap(find.text('Yeni bir satıra geçer.')); // a second try doesn't change the result
      await tester.pump();
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(store.saved['ch1-t1_3_2']!.due, DateTime(2026, 11, 29), reason: 'the first answer was wrong');

      await tester.tap(find.text('Atla'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Atla'));
      await tester.pumpAndSettle();
      expect(store.saved, hasLength(1));
      expect(find.text('Bugünlük bu kadar. Bu kartlar birkaç gün sonra yeniden gelecek.'), findsOneWidget);
      expect(find.textContaining('puan'), findsNothing, reason: 'no score at the end');
    });

    testWidgets('nothing due says so calmly', (tester) async {
      await pump(tester, MemoryStore([]));
      expect(find.textContaining('Şu an tekrar edilecek kart yok.'), findsOneWidget);
    });
  });

  testWidgets('the dashboard row says how many are ready', (tester) async {
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: ReviewDueCard(count: 3, onTap: () {})),
    ));
    expect(find.text('3 cards are ready to review'), findsOneWidget);
  });

  group('resume and review rows', () {
    Future<void> pump(WidgetTester tester, {required double width, required bool review, double scale = 1}) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('tr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(size: Size(width, 900), textScaler: TextScaler.linear(scale)),
          child: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(24),
              child: PairedCards(children: [
                (c) => ResumeCard(problem: kProblemsTr.first, updatedAt: null, compact: c, onTap: () {}),
                if (review) (c) => ReviewDueCard(count: 3, compact: c, onTap: () {}),
              ]),
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
    }

    testWidgets('side by side, same height, when both are there (dashboard column width)', (tester) async {
      await pump(tester, width: 482, review: true); // ~430 wide, like a 1069px window
      final resume = tester.getRect(find.byType(ResumeCard));
      final review = tester.getRect(find.byType(ReviewDueCard));
      expect(resume.top, review.top);
      expect(resume.height, review.height);
      expect(resume.right, lessThan(review.left));
      expect(find.text('Devam et'), findsNothing, reason: 'the whole card is the button');
      expect(tester.takeException(), isNull);
    });

    testWidgets('resume alone fills the row', (tester) async {
      await pump(tester, width: 1100, review: false);
      expect(tester.getSize(find.byType(ResumeCard)).width, 1100 - 48);
      expect(find.text('Devam et'), findsOneWidget);
    });

    testWidgets('stacked on a phone with large text', (tester) async {
      await pump(tester, width: 390, review: true, scale: 1.3);
      expect(tester.getRect(find.byType(ReviewDueCard)).top, greaterThan(tester.getRect(find.byType(ResumeCard)).bottom));
      expect(tester.takeException(), isNull);
    });
  });
}
