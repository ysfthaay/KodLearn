// The mistakes notebook (docs/next-steps-plan.md, Phase 2).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/data/error_help.dart';
import 'package:frontend/data/l10n/error_help_tr.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/logic/mistakes.dart';
import 'package:frontend/logic/review_deck.dart';
import 'package:frontend/pages/mistakes_page.dart';
import 'package:frontend/pages/review_page.dart';
import 'package:frontend/services/code_runner.dart';
import 'package:frontend/services/mistake_store.dart';
import 'package:frontend/services/review_store.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_player.dart';

import 'lesson_runnable_test.dart' show FakeRunner;
import 'review_deck_test.dart' show MemoryStore;

final _today = DateTime(2026, 11, 28);
final _turkishOnly = RegExp('[ğışĞİŞ]');

class MemoryMistakes implements MistakeStore {
  final Map<String, MistakeEntry> data;
  MemoryMistakes([Map<String, MistakeEntry>? data]) : data = data ?? {};

  @override
  Future<Map<String, MistakeEntry>> load() async => Map.of(data);

  @override
  Future<void> save(Map<String, MistakeEntry?> changes) async {
    changes.forEach((id, entry) => entry == null ? data.remove(id) : data[id] = entry);
  }

  @override
  Future<void> clear() async => data.clear();
}

PreferencesController _prefs({bool notebook = true, double scale = 1}) => PreferencesController()
  ..setForTest(AppPreferences.defaults.withValues({'mistakeNotebook': notebook, 'textScale': scale}));

Widget _app(Widget child, {String lang = 'tr', PreferencesController? prefs, MistakeStore? mistakes, CodeRunner Function()? runner}) =>
    MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: prefs ?? _prefs(),
        child: MistakeStoreScope(
          store: mistakes ?? MemoryMistakes(),
          child: CodeRunnerScope(create: runner ?? () => FakeRunner((_) => const []), child: child),
        ),
      ),
    );

const _quiz = QuizBlock(question: 'C hızlı mı?', options: [
  QuizOption(text: 'Evet', correct: true, why: 'Donanıma yakın.'),
  QuizOption(text: 'Hayır', correct: false, why: 'Aslında hızlı.'),
]);
const _challenge = ChallengeBlock(goal: 'Merhaba yazdır.', code: 'int main() { return 0; }', expectedOutput: 'Merhaba\n');
const _lesson = Lesson(cards: [
  LessonCard(title: 'Soru', blocks: [_quiz]),
  LessonCard(title: 'Görev', blocks: [_challenge]),
]);

void main() {
  group('notebook entries', () {
    test('error kinds are counted; cards are noted once; the newest day wins', () {
      var e = recordedEntry(null, MistakeType.error, _today, name: 'toplam');
      e = recordedEntry(e, MistakeType.error, _today.add(const Duration(days: 2)));
      expect((e.count, e.name, e.day), (2, 'toplam', DateTime(2026, 11, 30)));
      final c = recordedEntry(recordedEntry(null, MistakeType.quiz, _today), MistakeType.quiz, _today);
      expect(c.count, 1);
      expect(c.toMap().containsKey('c'), isFalse, reason: 'no counter on question entries');
    });

    test('the stored notebook survives a round trip and ignores bad entries', () {
      final e = MistakeEntry(MistakeType.error, _today, count: 3, name: 'x', header: 'stdio.h');
      final parsed = parseMistakes({'err:undeclared': e.toMap(), 'bad': {'t': 'quiz', 'd': '2026-11-28'}, 'card:x_1_0': {'t': 'nope'}, 'err:y': 3});
      expect(parsed.keys, ['err:undeclared']);
      expect((parsed['err:undeclared']!.count, parsed['err:undeclared']!.header), (3, 'stdio.h'));
    });

    test('card ids name the lesson, card and block', () {
      expect(parseCardMistakeId(cardMistakeId('ch1-t3', 7, 0)), (topicId: 'ch1-t3', card: 7, block: 0));
      expect(parseCardMistakeId('err:undeclared'), isNull);
    });

    test('a full notebook makes room by dropping the oldest', () {
      final full = {for (var i = 0; i < kMistakesMax; i++) 'err:k$i': MistakeEntry(MistakeType.error, _today.add(Duration(days: i)))};
      expect(oldestBeyond(full), ['err:k0']);
      expect(oldestBeyond({'err:a': MistakeEntry(MistakeType.error, _today)}), isEmpty);
    });
  });

  group('review deck', () {
    test('an error kind three times adds the questions on its card', () {
      // uninitialized → ch1-t3 card 8, which has a quiz.
      final twice = {'err:uninitialized': MistakeEntry(MistakeType.error, _today, count: 2)};
      final thrice = {'err:uninitialized': MistakeEntry(MistakeType.error, _today, count: 3)};
      expect(mistakeReviewItems(twice), isEmpty);
      final items = mistakeReviewItems(thrice);
      expect(items.map((i) => (i.topicId, i.card)).toSet(), {('ch1-t3', 7)});
      expect(items.every((i) => i.block is QuizBlock), isTrue);
    });

    test('a wrong answer brings its question into the deck even before the lesson is finished', () {
      final notebook = {cardMistakeId('ch1-t1', 4, 1): MistakeEntry(MistakeType.quiz, _today)};
      final items = deckItems(const [], notebook);
      expect(items.map((i) => i.id), contains('ch1-t1_4_1'));
    });

    test('deck items: the notebook first, each card once', () {
      final notebook = {cardMistakeId('ch1-t1', 4, 1): MistakeEntry(MistakeType.quiz, _today)};
      final items = deckItems(const ['ch1-t1'], notebook);
      expect(items.first.id, 'ch1-t1_4_1');
      expect(items.map((i) => i.id).toSet().length, items.length);
    });

    test('which error kinds can add review questions (the rest are only listed)', () {
      final adds = {
        for (final kind in kErrorHelpTr.keys)
          if (mistakeReviewItems({'err:$kind': MistakeEntry(MistakeType.error, _today, count: 3)}).isNotEmpty) kind,
      };
      // Cards with a quiz, prediction or gap to fill; checked so a content
      // change that removes them is noticed.
      expect(adds, containsAll(['uninitialized', 'assign-in-condition', 'format-mismatch']));
    });

    testWidgets('the review page shows a notebook question first', (tester) async {
      tester.view.physicalSize = const Size(1200, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final notebook = MemoryMistakes({'err:uninitialized': MistakeEntry(MistakeType.error, _today, count: 3)});
      await tester.pumpWidget(_app(
        ReviewStoreScope(store: MemoryStore([]), child: ReviewPage(today: _today)),
        mistakes: notebook,
      ));
      await tester.pumpAndSettle();
      final card = lessonFor('ch1-t3', 'tr')!.cards[7].title;
      expect(find.textContaining(card), findsOneWidget);
    });
  });

  group('recording', () {
    test('the recorder counts kinds, makes room, removes and clears', () async {
      final store = MemoryMistakes();
      final recorder = MistakeRecorder(store);
      await recorder.errors(const [
        ErrorHelp(kind: 'undeclared', values: {'name': 'x'}),
        ErrorHelp(kind: 'undeclared', values: {'name': 'y'}),
      ], today: _today);
      await recorder.errors(const [ErrorHelp(kind: 'undeclared')], today: _today);
      expect(store.data['err:undeclared']!.count, 2, reason: 'once per run');
      await recorder.card('ch1-t1', 4, 1, MistakeType.quiz, today: _today);
      expect(store.data.keys, containsAll(['err:undeclared', 'card:ch1-t1_4_1']));
      await recorder.remove('err:undeclared');
      expect(store.data.keys, ['card:ch1-t1_4_1']);
      await recorder.clear();
      expect(store.data, isEmpty);
    });

    testWidgets('a wrong first answer is noted; a right one or a later try is not', (tester) async {
      final store = MemoryMistakes();
      await tester.pumpWidget(_app(
        const Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t1', lesson: _lesson))),
        mistakes: store,
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hayır'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Evet'));
      await tester.pumpAndSettle();
      expect(store.data.keys, ['card:ch1-t1_0_0']);
      expect(store.data['card:ch1-t1_0_0']!.type, MistakeType.quiz);
    });

    testWidgets('nothing is noted with the notebook off', (tester) async {
      final store = MemoryMistakes();
      await tester.pumpWidget(_app(
        const Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t1', lesson: _lesson))),
        mistakes: store,
        prefs: _prefs(notebook: false),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hayır'));
      await tester.pumpAndSettle();
      expect(store.data, isEmpty);
    });

    testWidgets('a challenge is noted after three runs that miss, and compiler help kinds too', (tester) async {
      final store = MemoryMistakes();
      var run = 0;
      final runner = FakeRunner((_) {
        run++;
        return run == 1
            ? const [RunHelp([ErrorHelp(kind: 'missing-semicolon', line: 1)]), RunError('error'), RunDone(1)]
            : const [RunStarted(), RunOutput('Merhab\n'), RunDone(0)];
      });
      await tester.pumpWidget(_app(
        const Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t1', lesson: _lesson, initialCard: 1))),
        mistakes: store,
        runner: () => runner,
      ));
      await tester.pumpAndSettle();
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.text('Çalıştır'));
        await tester.pumpAndSettle();
      }
      expect(store.data.keys, ['err:missing-semicolon'], reason: 'two misses aren\'t a struggle yet');
      await tester.tap(find.text('Çalıştır'));
      await tester.pumpAndSettle();
      expect(store.data.keys, containsAll(['err:missing-semicolon', 'card:ch1-t1_1_0']));
      expect(store.data['card:ch1-t1_1_0']!.type, MistakeType.challenge);
    });
  });

  group('notebook page', () {
    Future<MemoryMistakes> pumpPage(WidgetTester tester, Map<String, MistakeEntry> data,
        {String lang = 'tr', Size size = const Size(1200, 1000), double scale = 1, bool on = true}) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      contentLanguage = lang;
      addTearDown(() => contentLanguage = 'tr');
      final store = MemoryMistakes(data);
      await tester.pumpWidget(_app(const MistakesPage(), lang: lang, mistakes: store, prefs: _prefs(notebook: on, scale: scale)));
      await tester.pumpAndSettle();
      return store;
    }

    final sample = {
      'err:undeclared': MistakeEntry(MistakeType.error, _today, count: 1, name: 'toplam'),
      'err:uninitialized': MistakeEntry(MistakeType.error, _today, count: 3, name: 'n'),
      cardMistakeId('ch1-t1', 4, 1): MistakeEntry(MistakeType.quiz, _today),
      cardMistakeId('ch1-t3', 4, 0): MistakeEntry(MistakeType.challenge, _today),
    };

    testWidgets('lists code mistakes and questions with links, and no counts', (tester) async {
      await pumpPage(tester, sample, lang: 'en');
      expect(find.text('In your code'), findsOneWidget);
      expect(find.text('Tricky questions'), findsOneWidget);
      expect(find.textContaining("isn't declared"), findsOneWidget);
      expect(find.textContaining('In your review cards'), findsOneWidget, reason: 'uninitialized came up 3 times');
      expect(find.textContaining('Try it yourself'), findsWidgets);
      expect(find.textContaining('3'), findsNothing, reason: 'no counters');
      expect(find.textContaining('Last: Nov 28'), findsWidgets);
      expect(find.textContaining(':00'), findsNothing, reason: 'a day, not a time');
    });

    testWidgets('"Got it" takes one out; clearing asks first and empties it', (tester) async {
      final store = await pumpPage(tester, sample, lang: 'en');
      await tester.tap(find.text('Got it').first);
      await tester.pumpAndSettle();
      expect(store.data.length, 3);
      await tester.ensureVisible(find.text('Clear the notebook'));
      await tester.tap(find.text('Clear the notebook'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(store.data.length, 3);
      await tester.tap(find.text('Clear the notebook'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Clear'));
      await tester.pumpAndSettle();
      expect(store.data, isEmpty);
      expect(find.textContaining('Your notebook is empty'), findsOneWidget);
    });

    testWidgets('says so when the notebook is off', (tester) async {
      await pumpPage(tester, const {}, lang: 'en', on: false);
      expect(find.textContaining('The mistakes notebook is off'), findsOneWidget);
    });

    for (final lang in ['tr', 'en', 'de']) {
      testWidgets('$lang, phone with large text: everything fits', (tester) async {
        await pumpPage(tester, sample, lang: lang, size: const Size(390, 2400), scale: 1.3);
        expect(tester.takeException(), isNull);
        if (lang != 'tr') {
          final texts = [for (final t in tester.widgetList<RichText>(find.byType(RichText))) t.text.toPlainText()];
          expect(texts.where(_turkishOnly.hasMatch), isEmpty);
        }
      });
    }
  });
}
