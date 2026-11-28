import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/data/glossary.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/pages/context_page.dart';
import 'package:frontend/pages/glossary_page.dart';
import 'package:frontend/services/speech.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/editor_clarity.dart';
import 'package:frontend/widgets/lesson_player.dart';
import 'package:frontend/widgets/lesson_text.dart';

Future<void> host(WidgetTester tester, Widget child,
    {String lang = 'tr', AppPreferences prefs = AppPreferences.defaults, Size size = const Size(1200, 1000)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  contentLanguage = lang;
  addTearDown(() => contentLanguage = 'tr');
  await tester.pumpWidget(MaterialApp(
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: PreferencesController()..setForTest(prefs),
      child: MediaQuery(data: MediaQueryData(size: size, disableAnimations: true), child: child),
    ),
  ));
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  group('lessons and problems', () {
    test('a problem finds the card it relies on, in the shown language', () {
      expect(refresherFor('3', 'tr'), (topicId: 'ch1-t4', card: 1, title: 'Temel tipler'));
      expect(refresherFor('1', 'en'), (topicId: 'ch1-t1', card: 2, title: 'Your first program'));
      expect(refresherFor('3', 'en'), (topicId: 'ch1-t4', card: 1, title: 'The basic types'));
      expect(refresherFor('3', 'de'), (topicId: 'ch1-t4', card: 1, title: 'Die Grundtypen'));
      expect(refresherFor('30', 'tr')?.topicId, 'ch6-t6');
      expect(refresherFor('30', 'de')?.topicId, 'ch6-t6');
    });

    testWidgets('the finished card offers the lesson\'s practice problems', (tester) async {
      String? opened;
      await host(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: LessonPlayer(
              topicId: 'ch1-t7',
              // The lesson's practice list, on a card with nothing to try first.
              lesson: Lesson(
                cards: const [LessonCard(title: 'Özet', blocks: [TextBlock('Özet.')])],
                practice: lessonFor('ch1-t7')!.practice,
              ),
              onPracticeProblem: (id) => opened = id,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Dersi bitir'));
      await tester.pumpAndSettle();
      expect(find.text('Şimdi pratik yap'), findsOneWidget);
      expect(find.text("Celsius'tan Fahrenheit'a"), findsOneWidget);
      expect(find.text('Dikdörtgen Çevresi'), findsOneWidget);
      await tester.tap(find.text('Dikdörtgen Çevresi'));
      expect(opened, '5');
    });

    testWidgets('a link can open the lesson on a given card', (tester) async {
      await host(tester, const ContextPage(topicId: 'ch1-t4', card: 1));
      expect(find.text('Temel tipler'), findsOneWidget);
      expect(find.text('2 / 8'), findsOneWidget);
    });

    testWidgets('the editor\'s task card offers the refresher', (tester) async {
      var tapped = false;
      await host(
        tester,
        Scaffold(
          body: TaskCard(
            description: 'Görev',
            expectedOutput: '78.50\n',
            fallbackSummary: '',
            loading: false,
            expanded: true,
            onToggle: () {},
            refresherTitle: 'Temel tipler',
            onRefresher: () => tapped = true,
          ),
        ),
      );
      await tester.tap(find.text('Hatırlatma: Temel tipler'));
      expect(tapped, isTrue);
    });
  });

  group('simpler explanation', () {
    Future<void> pumpCard(WidgetTester tester, AppPreferences prefs) => host(
          tester,
          Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t1', lesson: lessonFor('ch1-t1')!))),
          prefs: prefs,
        );

    testWidgets('folded by default, opens on tap', (tester) async {
      await pumpCard(tester, AppPreferences.defaults);
      expect(find.textContaining('bilgisayara ne yapacağını'), findsNothing);
      await tester.tap(find.text('Daha basit anlat'));
      await tester.pump();
      expect(find.textContaining('bilgisayara ne yapacağını'), findsOneWidget);
    });

    testWidgets('open by default with the Adım Adım mode', (tester) async {
      final steps = kPreferencePresets.firstWhere((p) => p.id == 'steps');
      await pumpCard(tester, AppPreferences.defaults.withValues(steps.values));
      expect(find.textContaining('bilgisayara ne yapacağını'), findsOneWidget);
    });
  });

  group('glossary', () {
    test('every language has every term', () {
      final ids = glossaryFor('tr').keys.toSet();
      expect(ids.length, greaterThanOrEqualTo(40));
      expect(glossaryFor('en').keys.toSet(), ids);
      expect(glossaryFor('de').keys.toSet(), ids);
    });

    test('links read as plain words', () {
      expect(plainLessonText('Bir [[variable|değişken]] ve [[compiler]].'), 'Bir değişken ve derleyici.');
    });

    testWidgets('a linked term opens its definition, and the glossary from there', (tester) async {
      await host(tester, const Scaffold(body: LessonText('Bir [[variable|değişken]] kutudur.')));
      expect(find.bySemanticsLabel(RegExp('değişken, sözlük terimi')), findsOneWidget);
      await tester.tap(find.text('değişken'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Bellekte bir değer tutan'), findsOneWidget);
      expect(find.text('Sözlükte aç'), findsOneWidget);
    });

    testWidgets('the glossary page lists and searches terms', (tester) async {
      await host(tester, const GlossaryPage(), lang: 'en', size: const Size(1440, 1000));
      expect(find.text('Glossary'), findsWidgets);
      await tester.enterText(find.byType(TextField), 'pointer');
      await tester.pump();
      expect(find.textContaining('holds the address of another variable'), findsOneWidget);
      expect(find.text('variable'), findsNothing);
      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
      expect(find.text('No term matches this search.'), findsOneWidget);
    });
  });

  group('read-aloud highlighting', () {
    test('paragraphs and bullets are the units read aloud', () {
      expect(lessonParagraphs('Bir.\nİki.\n\n- a\n- b'), ['Bir. İki.', 'a', 'b']);
    });

    testWidgets('the part being read is highlighted on the card', (tester) async {
      addTearDown(() {
        ReadAloudSpeech.speakingId.value = null;
        ReadAloudSpeech.speakingPart.value = null;
      });
      await host(tester, Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t1', lesson: lessonFor('ch1-t1')!))));
      // Card 1: title, then two paragraphs. Part 2 = second paragraph.
      ReadAloudSpeech.speakingId.value = 'lesson-ch1-t1-0';
      ReadAloudSpeech.speakingPart.value = 2;
      await tester.pump();
      expect(find.byWidgetPredicate((w) => w is LessonText && w.highlight == 1), findsOneWidget);
      ReadAloudSpeech.speakingPart.value = null;
      await tester.pump();
      expect(find.byWidgetPredicate((w) => w is LessonText && w.highlight != null), findsNothing);
    });
  });
}
