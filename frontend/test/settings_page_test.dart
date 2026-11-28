import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/pages/settings_page.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/l10n/app_localizations.dart';

/// Pumps the settings page at a screen size and text scale, with two
/// presets switched on so the "changed settings" card has content. Any
/// RenderFlex overflow is reported by Flutter as an error and fails the test.
Future<void> pumpSettings(WidgetTester tester, Size size, double textScale) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final controller = PreferencesController();
  final calm = kPreferencePresets.firstWhere((p) => p.id == 'calm');
  final steps = kPreferencePresets.firstWhere((p) => p.id == 'steps');
  controller.setForTest(AppPreferences.defaults
      .withValues({...calm.values, ...steps.values, 'textScale': textScale}));

  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: controller,
      child: Builder(builder: (context) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.linear(textScale), disableAnimations: true),
          child: const SettingsPage(),
        );
      }),
    ),
  ));
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  for (final (name, size, scale) in [
    ('wide desktop', const Size(1440, 900), 1.0),
    ('smallest three-column width', const Size(1200, 760), 1.0),
    ('three columns with very large text', const Size(1560, 900), 1.3),
    ('laptop with very large text (single column)', const Size(1100, 800), 1.3),
    ('tablet (single column)', const Size(800, 1000), 1.15),
    ('phone, very large text', const Size(390, 844), 1.3),
  ]) {
    testWidgets('lays out without overflow: $name', (tester) async {
      await pumpSettings(tester, size, scale);
      expect(tester.takeException(), isNull);
      expect(find.text('Erişilebilirlik'), findsOneWidget);
      expect(find.text("Dashboard'a Dön"), findsOneWidget);
      expect(find.text('Sakin Mod'), findsWidgets);
    });
  }

  for (final scale in [1.0, 1.3]) {
    testWidgets('wide layout matches the dashboard: back | banner + panel | cards (text x$scale)', (tester) async {
      final width = 1600 * scale;
      await pumpSettings(tester, Size(width, 900), scale);
      Rect rectOf(Finder f, Type type) => tester.getRect(find.ancestor(of: f, matching: find.byType(type)).first);

      final back = rectOf(find.text("Dashboard'a Dön"), InkWell);
      final banner = rectOf(find.text('Erişilebilirlik'), ClipRRect); // the banner's outer edge
      final panelTitle = tester.getRect(find.text('Ayarlar'));
      final firstPreset = tester.getRect(find.text('Sakin Mod').first);
      final changedCard = tester.getRect(find.text('Değişen Ayarlar'));

      // Left column (1/4 of the width): only the back button, full column width.
      expect(back.right, lessThan(banner.left));
      expect(back.width, greaterThan(width / 4 - 60));
      expect(back.top, moreOrLessEquals(banner.top, epsilon: 2)); // back's InkWell sits inside its 1.5 px border
      // Centre column: the settings panel and presets sit under the banner.
      for (final r in [panelTitle, firstPreset]) {
        expect(r.left, greaterThanOrEqualTo(banner.left));
        expect(r.right, lessThanOrEqualTo(banner.right));
        expect(r.top, greaterThan(banner.bottom));
      }
      // Right column: summary cards.
      expect(changedCard.left, greaterThan(banner.right));
    });
  }

  testWidgets('back button and presets are keyboard-focusable buttons', (tester) async {
    await pumpSettings(tester, const Size(1440, 900), 1.0);
    final handle = tester.ensureSemantics();
    expect(
      tester.getSemantics(find.text("Dashboard'a Dön")),
      matchesSemantics(isButton: true, isFocusable: true, hasTapAction: true, hasFocusAction: true,
          label: "Dashboard'a Dön\nProblemlere ve ilerlemene geri dön"),
    );
    expect(find.bySemanticsLabel(RegExp('^Sakin Mod\\.')), findsOneWidget);
    handle.dispose();
  });
}
