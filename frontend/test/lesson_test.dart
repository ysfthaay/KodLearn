import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/data/l10n/lessons_tr.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/pages/context_page.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_player.dart';

final _turkishOnly = RegExp('[ğışĞİŞ]');

/// Every lesson except the sample (ch1-t1), which has its own tests above.
final _lessons = kLessonsTr.keys.where((id) => id != 'ch1-t1').toList();

// A small lesson: a text card, then a card with one question.
const _quizLesson = Lesson(cards: [
  LessonCard(title: 'Giriş', blocks: [TextBlock('Merhaba.')]),
  LessonCard(title: 'Bir soru', blocks: [
    QuizBlock(question: 'C hızlı mı?', options: [
      QuizOption(text: 'Evet', correct: true, why: 'Donanıma yakın.'),
      QuizOption(text: 'Hayır', correct: false, why: 'Aslında hızlı.'),
    ]),
  ]),
]);

// Nothing to try: finishing works straight away.
const _readingLesson = Lesson(cards: [
  LessonCard(title: 'Read me', blocks: [TextBlock('Just reading.')]),
]);

Future<void> pumpHost(WidgetTester tester, Widget child,
    {String lang = 'tr', Size size = const Size(1200, 900), double scale = 1.0}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  contentLanguage = lang;
  addTearDown(() => contentLanguage = 'tr');
  final controller = PreferencesController()..setForTest(AppPreferences.defaults.withValue('textScale', scale));
  await tester.pumpWidget(MaterialApp(
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: controller,
      child: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale), disableAnimations: true),
          child: child,
        ),
      ),
    ),
  ));
  await tester.pump(const Duration(seconds: 1));
}

List<String> shownTexts(WidgetTester tester) => [
      for (final w in tester.widgetList<Text>(find.byType(Text))) w.data ?? w.textSpan?.toPlainText() ?? '',
      for (final w in tester.widgetList<RichText>(find.byType(RichText))) w.text.toPlainText(),
    ];

void main() {
  group('lesson data', () {
    test('the sample lesson exists in every language with the same cards', () {
      final tr = lessonFor('ch1-t1', 'tr')!;
      for (final lang in ['en', 'de']) {
        final other = lessonFor('ch1-t1', lang)!;
        expect(other.cards.length, tr.cards.length);
        for (var i = 0; i < tr.cards.length; i++) {
          expect(other.cards[i].blocks.map((b) => b.runtimeType), tr.cards[i].blocks.map((b) => b.runtimeType));
          expect(other.cards[i].title, isNot(tr.cards[i].title));
        }
      }
    });

    test('unknown topics have no lesson; the language follows the app', () {
      expect(lessonFor('ch9-t1'), isNull);
      contentLanguage = 'en';
      addTearDown(() => contentLanguage = 'tr');
      expect(lessonFor('ch1-t1')!.cards.first.title, 'What is C?');
    });

    test('lessons are worth 2 points', () => expect(kLessonPoints, 2));
  });

  group('lesson player', () {
    late List<int> changes;
    late int finishedCalls;

    Future<void> pumpPlayer(WidgetTester tester, {LessonCompletion? completion, String lang = 'tr', Lesson? lesson}) async {
      changes = [];
      finishedCalls = 0;
      await pumpHost(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: LessonPlayer(
              topicId: 'ch1-t1',
              lesson: lesson ?? lessonFor('ch1-t1', lang)!,
              onCardChanged: changes.add,
              onFinished: () async {
                finishedCalls++;
                return completion;
              },
              onPractice: () {},
            ),
          ),
        ),
        lang: lang,
      );
    }

    testWidgets('Next and Back move one card; Back is off on the first card', (tester) async {
      await pumpPlayer(tester);
      expect(find.text('C nedir?'), findsOneWidget);
      expect(find.text('1 / 10'), findsOneWidget);
      expect(tester.widget<OutlinedButton>(find.ancestor(of: find.text('Önceki'), matching: find.byType(OutlinedButton))).onPressed, isNull);

      await tester.tap(find.text('Sonraki'));
      await tester.pumpAndSettle();
      expect(find.text('Neden C öğrenmeli?'), findsOneWidget);
      expect(changes, [1]);

      await tester.tap(find.text('Önceki'));
      await tester.pumpAndSettle();
      expect(find.text('C nedir?'), findsOneWidget);
    });

    testWidgets('arrow keys move between cards', (tester) async {
      await pumpPlayer(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.text('İlk programın'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(find.text('Neden C öğrenmeli?'), findsOneWidget);
    });

    testWidgets('a dot jumps to its card and is a labelled button', (tester) async {
      await pumpPlayer(tester);
      expect(find.bySemanticsLabel('4. karta git'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('4. karta git'));
      await tester.pumpAndSettle();
      expect(find.text('Satır satır'), findsOneWidget);
    });

    testWidgets('code blocks are highlighted and selectable', (tester) async {
      await pumpPlayer(tester);
      await tester.tap(find.bySemanticsLabel('4. karta git'));
      await tester.pumpAndSettle();
      expect(find.byType(LessonCode), findsOneWidget);
      expect(find.textContaining('printf("Merhaba Dunya!\\n");', findRichText: true), findsWidgets);
    });

    testWidgets('clicking through is not finishing: the exercises left are listed, with a way back', (tester) async {
      await pumpPlayer(tester, completion: const LessonCompletion(newlyCompleted: true, points: 2));
      await tester.tap(find.bySemanticsLabel('10. karta git'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dersi bitir'));
      await tester.pumpAndSettle();
      expect(find.text('Neredeyse bitti!'), findsOneWidget);
      expect(find.textContaining('Ders tamamlandı!'), findsNothing);
      expect(finishedCalls, 0, reason: 'no points for clicking through');

      final lesson = lessonFor('ch1-t1')!;
      final exercises = [
        for (final card in lesson.cards)
          for (final b in card.blocks)
            if (b is! TextBlock && b is! CodeBlock && b is! ReflectBlock && b is! SimplerBlock) b,
      ];
      expect(exercises, isNotEmpty);
      final items = find.byWidgetPredicate((w) => w is Text && (w.data ?? '').contains(RegExp(r'^\d+\. .+: ')));
      expect(items, findsNWidgets(exercises.length));

      // Each item goes back to its card.
      final first = tester.widget<Text>(items.first).data!;
      await tester.tap(items.first);
      await tester.pumpAndSettle();
      expect(find.text(first.substring(first.indexOf(' ') + 1, first.indexOf(':'))), findsOneWidget);
    });

    testWidgets('finishing asks for the points once, after the exercises, and shows them', (tester) async {
      await pumpPlayer(tester, completion: const LessonCompletion(newlyCompleted: true, points: 2), lesson: _quizLesson);
      await tester.tap(find.text('Sonraki'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dersi bitir'));
      await tester.pumpAndSettle();
      expect(find.text('Neredeyse bitti!'), findsOneWidget);
      expect(finishedCalls, 0);

      await tester.tap(find.text('2. Bir soru: Soruyu cevapla'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hayır'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dersi bitir'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Ders tamamlandı!'), findsOneWidget, reason: 'a wrong answer still counts as trying');
      expect(find.text('+2 puan'), findsOneWidget);
      expect(finishedCalls, 1);

      // Back and forward again: no second request.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(finishedCalls, 1);

      await tester.tap(find.text('Baştan başla'));
      await tester.pumpAndSettle();
      expect(find.text('Giriş'), findsOneWidget);
    });

    testWidgets('a lesson finished before says so instead of points', (tester) async {
      await pumpPlayer(tester, completion: const LessonCompletion(newlyCompleted: false, points: 0), lang: 'en', lesson: _readingLesson);
      await tester.tap(find.text('Finish lesson'));
      await tester.pumpAndSettle();
      expect(find.text('You finished this lesson before.'), findsOneWidget);
      expect(find.textContaining('points'), findsNothing);
    });
  });

  for (final lang in ['tr', 'en', 'de']) {
    for (final (name, size, scale) in [
      ('desktop', const Size(1440, 900), 1.0),
      ('laptop, very large text', const Size(1100, 800), 1.3),
      ('phone, very large text', const Size(390, 844), 1.3),
    ]) {
      testWidgets('topic page with its lesson ($lang, $name): no overflow, all cards', (tester) async {
        await pumpHost(tester, const ContextPage(topicId: 'ch1-t1'), lang: lang, size: size, scale: scale);
        final lesson = lessonFor('ch1-t1', lang)!;
        for (var i = 0; i < lesson.cards.length; i++) {
          expect(tester.takeException(), isNull, reason: 'card ${i + 1}');
          expect(find.text(lesson.cards[i].title), findsOneWidget);
          if (lang != 'tr') {
            expect(shownTexts(tester).where(_turkishOnly.hasMatch), isEmpty, reason: 'card ${i + 1}');
          }
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull, reason: 'finished card');
      });
    }
  }

  test('every lesson is there in Turkish, English and German, with the same cards', () {
    for (final id in kLessonsTr.keys) {
      final tr = lessonFor(id, 'tr')!;
      for (final lang in ['en', 'de']) {
        final other = lessonFor(id, lang);
        expect(other, isNotNull, reason: '$id has no $lang version');
        expect(other!.cards.length, tr.cards.length, reason: '$id in $lang');
      }
    }
  });

  for (final id in _lessons) {
    for (final lang in ['tr', 'en', 'de']) {
      for (final (name, size, scale) in [
        ('desktop', const Size(1440, 900), 1.0),
        ('phone, very large text', const Size(390, 844), 1.3),
      ]) {
        testWidgets('$id, $lang ($name): every card fits', (tester) async {
          await pumpHost(tester, ContextPage(topicId: id), lang: lang, size: size, scale: scale);
          final lesson = lessonFor(id, lang)!;
          for (var i = 0; i < lesson.cards.length; i++) {
            expect(tester.takeException(), isNull, reason: 'card ${i + 1}');
            expect(find.text(lesson.cards[i].title), findsOneWidget, reason: 'card ${i + 1}');
            if (lang != 'tr') {
              expect(shownTexts(tester).where(_turkishOnly.hasMatch), isEmpty, reason: 'card ${i + 1} shows Turkish in $lang');
            }
            await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
            await tester.pumpAndSettle();
          }
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
