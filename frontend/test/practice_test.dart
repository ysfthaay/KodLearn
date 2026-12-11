// Verified practice (docs/next-steps-plan.md, Phase 4).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/l10n/practice_de.dart';
import 'package:frontend/data/l10n/practice_en.dart';
import 'package:frontend/data/l10n/practice_tr.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/data/practice.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/logic/review_deck.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_player.dart';

void main() {
  test('every variation is the same kind of exercise as the one it varies, in every language', () {
    for (final (lang, practice) in [('tr', kPracticeTr), ('en', kPracticeEn), ('de', kPracticeDe)]) {
      expect(practice, isNotEmpty, reason: lang);
      for (final MapEntry(:key, :value) in practice.entries) {
        final [topic, card, block] = [key.substring(0, key.indexOf('_')), ...key.substring(key.indexOf('_') + 1).split('_')];
        final source = lessonFor(topic, lang)!.cards[int.parse(card)].blocks[int.parse(block)];
        for (final v in value) {
          expect(v.runtimeType, source.runtimeType, reason: '$lang $key');
        }
      }
    }
  });

  test('variations are found per language; none means none', () {
    expect(practiceFor('ch1-t6', 7, 0, 'tr'), hasLength(3));
    final de = practiceFor('ch1-t6', 7, 0, 'de');
    expect(de, isNotEmpty);
    expect(de, isNot(same(practiceFor('ch1-t6', 7, 0, 'tr'))), reason: 'each language has its own');
    expect(practiceFor('ch9-t9', 0, 0, 'tr'), isEmpty);
  });

  testWidgets('"One more" appears once the exercise is tried, and gives a different one each time', (tester) async {
    tester.view.physicalSize = const Size(1200, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final lesson = lessonFor('ch1-t6', 'tr')!;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('tr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: PreferencesController(),
        child: Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t6', lesson: lesson, initialCard: 7))),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Bir tane daha'), findsNothing, reason: 'not before trying');
    await tester.enterText(find.byType(TextField).first, '%');
    await tester.tap(find.text('Kontrol et'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Bir tane daha'));
    await tester.tap(find.text('Bir tane daha'));
    await tester.pumpAndSettle();
    expect(find.text('Benzer bir alıştırma · 1/3'), findsOneWidget);
    final first = (kPracticeTr['ch1-t6_7_0']![0] as FillGapBlock).code;
    expect(find.textContaining(first.split('\n')[3].trim().split(' ').take(2).join(' ')), findsWidgets);
    await tester.ensureVisible(find.text('Bir tane daha'));
    await tester.tap(find.text('Bir tane daha'));
    await tester.pumpAndSettle();
    expect(find.text('Benzer bir alıştırma · 2/3'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('the review deck shows the original first, then rotates by due day', () {
    final lesson = lessonFor('ch1-t6', 'tr')!;
    final item = ReviewItem(id: 'ch1-t6_7_0', topicId: 'ch1-t6', card: 7, lessonCard: lesson.cards[7], block: lesson.cards[7].blocks[0]);
    final variations = practiceFor('ch1-t6', 7, reviewBlockIndex(item), 'tr');
    expect(reviewBlockIndex(item), 0);
    expect(reviewVariant(item, null, variations), same(item.block));
    final shown = {
      for (var d = 0; d < 8; d++) reviewVariant(item, ReviewEntry(1, DateTime(2026, 12, 1 + d)), variations),
    };
    expect(shown.length, 4, reason: 'the original and its three variations');
    expect(reviewVariant(item, ReviewEntry(1, DateTime(2026, 12, 3)), const []), same(item.block));
  });
}
