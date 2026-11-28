import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/pages/profile_page.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/l10n/app_localizations.dart';

final _user = <String, dynamic>{
  'name': 'Ayşe',
  'surname': 'Yılmaz',
  'email': 'ayse@example.com',
  'level': 'intermediate',
  'totalScore': 70,
  'streak': 4,
  'completedProblems': ['1', '2', '3', '4', '6', '7', '11'],
  'dailyActivity': {'2026-11-25': 3, '2026-11-26': 1},
};

Future<void> pumpProfile(WidgetTester tester, Size size, double textScale) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final controller = PreferencesController()..setForTest(AppPreferences.defaults.withValue('textScale', textScale));
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: controller,
      child: Builder(builder: (context) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale), disableAnimations: true),
          child: ProfilePage(testUserData: _user),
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
      await pumpProfile(tester, size, scale);
      expect(tester.takeException(), isNull);
      expect(find.text('Ayşe Yılmaz'), findsOneWidget);
      expect(find.text('Orta Seviye'), findsOneWidget);
      expect(find.text('7/30'), findsOneWidget);
      expect(find.text('4 gün'), findsOneWidget);
    });
  }

  testWidgets('wide layout matches the dashboard: back | banner + panel | cards', (tester) async {
    await pumpProfile(tester, const Size(1600, 900), 1.0);
    Rect rectOf(Finder f, Type type) => tester.getRect(find.ancestor(of: f, matching: find.byType(type)).first);
    final back = rectOf(find.text("Dashboard'a Dön"), InkWell);
    final banner = rectOf(find.text('Ayşe Yılmaz'), ClipRRect); // the banner's outer edge
    final panelTitle = tester.getRect(find.text('İlerleme'));
    final overall = tester.getRect(find.text('Genel İlerleme'));

    expect(back.right, lessThan(banner.left));
    expect(back.top, moreOrLessEquals(banner.top, epsilon: 2)); // back's InkWell sits inside its 1.5 px border
    expect(panelTitle.left, greaterThanOrEqualTo(banner.left));
    expect(panelTitle.top, greaterThan(banner.bottom));
    expect(overall.left, greaterThan(banner.right));
  });

  testWidgets('recent completions list newest first', (tester) async {
    await pumpProfile(tester, const Size(1600, 900), 1.0);
    final first = tester.getRect(find.text('Faktöriyel Hesaplama').last); // id 11, solved last
    final later = tester.getRect(find.text('Tek mi Çift mi?').last); // id 7
    expect(first.top, lessThan(later.top));
  });
}
