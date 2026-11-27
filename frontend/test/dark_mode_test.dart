import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/pages/profile_page.dart';
import 'package:frontend/pages/settings_page.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/theme/kod_palette.dart';
import 'package:frontend/l10n/app_localizations.dart';

double contrast(Color fg, Color bg) {
  final a = Color.alphaBlend(fg, bg).computeLuminance();
  final b = bg.computeLuminance();
  return (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05);
}

Future<void> pumpDark(WidgetTester tester, Widget page, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  kod = KodPalette.dark;
  addTearDown(() => kod = KodPalette.light);

  final controller = PreferencesController();
  controller.setForTest(AppPreferences.defaults.withValue('theme', 'dark'));
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: kod.accent, brightness: Brightness.dark)),
    home: PreferencesScope(
      controller: controller,
      child: MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: page,
      ),
    ),
  ));
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  test('theme setting: follows the system by default, light and dark allowed', () {
    expect(AppPreferences.defaults.theme, 'system');
    expect(kPreferenceSpecs['theme']!.choices, ['system', 'light', 'dark']);
    expect(AppPreferences.defaults.withValue('theme', 'dark').theme, 'dark');
  });

  for (final (name, p) in [('light', KodPalette.light), ('dark', KodPalette.dark)]) {
    test('$name palette is readable', () {
      for (final surface in [p.surface, p.bg]) {
        expect(contrast(p.ink, surface), greaterThanOrEqualTo(7), reason: 'ink');
        expect(contrast(p.inkMuted, surface), greaterThanOrEqualTo(4.5), reason: 'muted ink');
      }
      expect(contrast(p.accent, p.surface), greaterThanOrEqualTo(4.5), reason: 'accent text');
      expect(contrast(p.danger, p.surface), greaterThanOrEqualTo(3), reason: 'danger');
      expect(contrast(p.success, p.surface), greaterThanOrEqualTo(3), reason: 'success');
      expect(contrast(p.gentle, p.surface), greaterThanOrEqualTo(4.5), reason: 'gentle');
      expect(contrast(p.ink, p.surfaceTint), greaterThanOrEqualTo(7), reason: 'hint bubble');
      expect(contrast(p.onAccent, p.accent), greaterThanOrEqualTo(3), reason: 'button label');
    });
  }

  testWidgets('accessibility page in dark mode: dark surfaces, light text, theme choice shown', (tester) async {
    await pumpDark(tester, const SettingsPage(), const Size(1440, 900));
    expect(tester.takeException(), isNull);
    expect(find.text('Tema'), findsOneWidget);
    expect(find.text('Koyu'), findsWidgets);

    final title = tester.widget<Text>(find.text('Tema'));
    expect(title.style?.color, KodPalette.dark.ink);
    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
    expect(scaffold.backgroundColor, KodPalette.dark.bg);
  });

  testWidgets('profile page lays out in dark mode', (tester) async {
    await pumpDark(
        tester,
        const ProfilePage(testUserData: {'name': 'Ayşe', 'surname': 'Yılmaz', 'email': 'ayse@example.com', 'totalScore': 70, 'streak': 4, 'completedProblems': ['1', '2'], 'dailyActivity': {'2026-11-26': 1}}),
        const Size(1440, 900));
    expect(tester.takeException(), isNull);
  });
}
