import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/pages/profile_page.dart';
import 'package:frontend/pages/settings_page.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/editor_clarity.dart';
import 'package:frontend/widgets/focus_widgets.dart';

// The pages in English and German: long German words are where layouts
// overflow, and any text still hard-coded in Turkish shows up here.

const _sizes = [
  ('wide desktop', Size(1440, 900), 1.0),
  ('smallest three-column width', Size(1200, 760), 1.0),
  ('three columns with very large text', Size(1560, 900), 1.3),
  ('laptop with very large text', Size(1100, 800), 1.3),
  ('tablet', Size(800, 1000), 1.15),
  ('phone, very large text', Size(390, 844), 1.3),
];

const _user = <String, dynamic>{
  'name': 'Alex',
  'surname': 'Morgan',
  'email': 'alex@example.com',
  'level': 'intermediate',
  'totalScore': 70,
  'streak': 4,
  'completedProblems': ['1', '2', '3'],
  'dailyActivity': {'2026-11-25': 3, '2026-11-26': 1},
};

/// Letters that exist in Turkish but not in English or German. Any of them
/// on an English or German page means a text was missed.
final _turkishOnly = RegExp('[ğışĞİŞ]');

/// Common Turkish interface words written without Turkish-only letters
/// (a hard-coded "tamam" slipped past the letter check once).
final _turkishWords = RegExp(r'\b(tamam|adım|gün|ipucu|görev|bölüm|seviye|kilitli|sonraki|dön|yok|var|ile|ve)\b', caseSensitive: false);
bool _looksTurkish(String s) => _turkishOnly.hasMatch(s) || _turkishWords.hasMatch(s);

Future<AppLocalizations> pump(WidgetTester tester, Widget page, String code, Size size, double scale,
    {AppPreferences prefs = AppPreferences.defaults}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final controller = PreferencesController()..setForTest(prefs.withValue('textScale', scale));
  await tester.pumpWidget(MaterialApp(
    locale: Locale(code),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: controller,
      child: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale), disableAnimations: true),
          child: page,
        ),
      ),
    ),
  ));
  await tester.pump(const Duration(seconds: 1));
  return lookupAppLocalizations(Locale(code));
}

/// Every piece of text on screen (plain and rich).
List<String> shownTexts(WidgetTester tester) => [
      for (final w in tester.widgetList<Text>(find.byType(Text))) w.data ?? w.textSpan?.toPlainText() ?? '',
      for (final w in tester.widgetList<RichText>(find.byType(RichText))) w.text.toPlainText(),
    ];

void main() {
  for (final code in ['en', 'de']) {
    group(code, () {
      for (final (name, size, scale) in _sizes) {
        testWidgets('accessibility page: $name, no overflow, nothing left in Turkish', (tester) async {
          // Two modes on, so the changed-settings card has content too.
          final prefs = AppPreferences.defaults.withValues({
            for (final p in kPreferencePresets.where((p) => p.id != 'focus')) ...p.values,
          });
          final l = await pump(tester, const SettingsPage(), code, size, scale, prefs: prefs);
          expect(tester.takeException(), isNull);
          expect(find.text(l.pageAccessibility), findsWidgets);
          expect(find.text(l.presetCalmTitle), findsWidgets);
          final leaks = shownTexts(tester).where(_looksTurkish).toList();
          expect(leaks, isEmpty, reason: 'Turkish text on the $code page');
        });

        testWidgets('profile page: $name, no overflow, content translated too', (tester) async {
          contentLanguage = code;
          addTearDown(() => contentLanguage = 'tr');
          final l = await pump(tester, const ProfilePage(testUserData: _user), code, size, scale);
          expect(tester.takeException(), isNull);
          expect(find.text(l.levelIntermediate), findsOneWidget);
          expect(find.text(l.daysCount(4)), findsOneWidget);
          expect(find.text(l.chapterProgress), findsOneWidget);
          final leaks = shownTexts(tester).where(_looksTurkish).toList();
          expect(leaks, isEmpty, reason: 'Turkish text on the $code profile');
        });
      }

      testWidgets('status line explains a wrong answer in $code', (tester) async {
        final l = await pump(
          tester,
          Scaffold(
            body: Column(children: [
              RunStatusBar(
                phase: RunPhase.graded,
                outcome: const RunOutcome(
                  status: 'SUCCESS',
                  accuracy: 80,
                  gradeCheck: 'similarity',
                  expectedOutput: 'Cevre: 22\n',
                  output: 'Cevre:22\n',
                ),
                hasProblem: true,
                errorLine: 0,
                onShowComparison: () {},
                onShowTerminal: () {},
              ),
            ]),
          ),
          code,
          const Size(1200, 800),
          1.0,
        );
        expect(find.text(l.showDifference), findsOneWidget);
        expect(find.textContaining(l.diffAlmost.trim()), findsOneWidget);
        expect(shownTexts(tester).where(_looksTurkish), isEmpty);
      });

      testWidgets('focus timer speaks $code', (tester) async {
        final l = await pump(
          tester,
          Scaffold(
            body: Center(
              child: FocusTimerChip(
                timer: const FocusTimerView(phase: 'idle', paused: false, minutesLeft: 25, workMinutes: 25, restMinutes: 5),
                onAction: (_) {},
              ),
            ),
          ),
          code,
          const Size(800, 600),
          1.0,
        );
        expect(find.text(l.timerFocus(25)), findsOneWidget);
        await tester.tap(find.text(l.timerFocus(25)));
        await tester.pumpAndSettle();
        expect(find.text(l.timerStart(25)), findsOneWidget);
      });
    });
  }
}
