import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/l10n/languages.dart';
import 'package:frontend/pages/settings_page.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/language_menu.dart';

/// Pumps [home] the way main.dart sets up the app's language: the
/// `language` preference, the browser's locales, Turkish as the fallback.
Future<void> pumpApp(
  WidgetTester tester,
  Widget home, {
  String language = 'system',
  List<Locale> browser = const [Locale('tr', 'TR')],
  Size size = const Size(1440, 900),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  tester.platformDispatcher.localesTestValue = browser;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);

  final controller = PreferencesController()
    ..setForTest(AppPreferences.defaults.withValue('language', language));
  await tester.pumpWidget(MaterialApp(
    locale: localeForPreference(language),
    supportedLocales: kSupportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: PreferencesScope(
      controller: controller,
      child: MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: true),
        child: home,
      ),
    ),
  ));
  await tester.pump(const Duration(seconds: 1));
}

String titleShown(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(Scaffold).first)).languageTitle;

void main() {
  test('language setting: follows the system by default', () {
    expect(AppPreferences.defaults.language, 'system');
    expect(kPreferenceSpecs['language']!.choices, ['system', 'tr', 'en', 'de']);
    expect(AppPreferences.fromMap({'language': 'fr'}).language, 'system', reason: 'unknown codes from storage are dropped');
    expect(AppPreferences.fromMap({'language': 'de'}).language, 'de');
  });

  test('every language has every text, with the same placeholders', () {
    Map<String, dynamic> read(String code) =>
        jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync()) as Map<String, dynamic>;
    Set<String> keys(Map<String, dynamic> m) => m.keys.where((k) => !k.startsWith('@')).toSet();
    Set<String> placeholders(String s) => RegExp(r'\{(\w+)[,}]').allMatches(s).map((m) => m[1]!).toSet();

    final tr = read('tr');
    for (final (code, _) in kAppLanguages.where((l) => l.$1 != 'tr')) {
      final other = read(code);
      expect(keys(other), keys(tr), reason: 'app_$code.arb keys');
      for (final k in keys(tr)) {
        expect(placeholders(other[k] as String), placeholders(tr[k] as String), reason: '$code: $k');
      }
    }
  });

  group('which language opens', () {
    final page = Scaffold(body: Builder(builder: (c) => Text(c.l10n.languageTitle)));

    testWidgets('a supported browser language is used', (tester) async {
      await pumpApp(tester, page, browser: const [Locale('de', 'DE')]);
      expect(find.text('Sprache'), findsOneWidget);
    });

    testWidgets('an unsupported browser language falls back to Turkish', (tester) async {
      await pumpApp(tester, page, browser: const [Locale('fr', 'FR')]);
      expect(find.text('Dil'), findsOneWidget);
    });

    testWidgets("the browser's second language is used when the first isn't supported", (tester) async {
      await pumpApp(tester, page, browser: const [Locale('fr', 'FR'), Locale('en', 'GB')]);
      expect(find.text('Language'), findsOneWidget);
    });

    testWidgets('the learner\'s choice beats the browser', (tester) async {
      await pumpApp(tester, page, language: 'en', browser: const [Locale('de', 'DE')]);
      expect(find.text('Language'), findsOneWidget);
    });
  });

  for (final (code, title, system) in [('tr', 'Dil', 'Sistem'), ('en', 'Language', 'System'), ('de', 'Sprache', 'System')]) {
    for (final (name, size) in [('desktop', const Size(1440, 900)), ('phone', const Size(390, 844))]) {
      testWidgets('Dil setting in $code on $name: translated, all languages offered, no overflow', (tester) async {
        await pumpApp(tester, const SettingsPage(), language: code, size: size);
        expect(tester.takeException(), isNull);
        final row = find.ancestor(of: find.text(title), matching: find.byType(Padding)).first;
        expect(find.descendant(of: row, matching: find.text(system)), findsWidgets);
        for (final (_, language) in kAppLanguages) {
          expect(find.descendant(of: row, matching: find.text(language)), findsWidgets);
        }
      });
    }
  }

  testWidgets('login language menu shows the language in use and offers all of them', (tester) async {
    await pumpApp(
      tester,
      const Scaffold(backgroundColor: Colors.black, body: Center(child: LanguageMenu())),
      browser: const [Locale('de', 'DE')],
    );
    expect(find.text('DE'), findsOneWidget);
    expect(find.byTooltip('Sprache ändern'), findsOneWidget);

    await tester.tap(find.text('DE'));
    await tester.pumpAndSettle();
    for (final (_, name) in kAppLanguages) {
      expect(find.text(name), findsOneWidget);
    }
    expect(find.text('System'), findsOneWidget);
  });
}
