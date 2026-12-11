// The information notice (KVKK Article 10, docs/kvkk-review.md).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/data/privacy_notice.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/pages/privacy_page.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/insights_consent.dart';
import 'package:go_router/go_router.dart';

final _turkishOnly = RegExp('[ğışĞİŞ]');

Future<GoRouter> _pump(WidgetTester tester, {String lang = 'tr', Size size = const Size(1000, 900), double scale = 1}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  contentLanguage = lang;
  addTearDown(() => contentLanguage = 'tr');
  final router = GoRouter(initialLocation: '/home', routes: [
    GoRoute(
      path: '/home',
      builder: (context, _) => Scaffold(body: TextButton(onPressed: () => askToShareInsights(context), child: const Text('ask'))),
    ),
    GoRoute(path: '/privacy', builder: (_, _) => const PrivacyPage()),
  ]);
  await tester.pumpWidget(MaterialApp.router(
    routerConfig: router,
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, child) => PreferencesScope(
      controller: PreferencesController(),
      child: MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)), child: child!),
    ),
  ));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  test('every language has the same sections and names the controller and the rights', () {
    final count = kPrivacyNotice['tr']!.length;
    for (final lang in ['tr', 'en', 'de']) {
      final notice = kPrivacyNotice[lang]!;
      expect(notice.length, count, reason: lang);
      final all = notice.map((s) => '${s.title} ${s.body}').join(' ');
      expect(all, contains(kDataController), reason: lang);
      expect(all, contains(kDataControllerEmail), reason: lang);
      expect(all, contains('12'), reason: '$lang: says how long insights are kept');
      expect(all, contains(RegExp('Belçika|Belgium|Belgien')), reason: '$lang: says data goes abroad');
      // The placeholders are Turkish until they're filled in.
      final own = [kDataController, kDataControllerAddress, kDataControllerEmail].fold(all, (t, p) => t.replaceAll(p, ''));
      if (lang != 'tr') expect(_turkishOnly.hasMatch(own), isFalse, reason: lang);
    }
  });

  testWidgets('the insights question links the notice, and back returns to it', (tester) async {
    final router = await _pump(tester, lang: 'en');
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Read the privacy notice'));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/privacy');
    expect(find.text('Data controller'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Yes, share'), findsOneWidget, reason: 'the question is still waiting');
  });

  for (final lang in ['tr', 'en', 'de']) {
    testWidgets('$lang, phone with large text: the notice fits', (tester) async {
      final router = await _pump(tester, lang: lang, size: const Size(360, 800), scale: 1.3);
      router.go('/privacy');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text(kPrivacyNotice[lang]!.first.title), findsOneWidget);
    });
  }
}
