import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/onboarding_tour.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  testWidgets('last tour step offers the presets, optionally, without diagnosis wording', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    appPreferences.setForTest(AppPreferences.defaults);
    addTearDown(() => appPreferences.setForTest(AppPreferences.defaults));

    var finished = false;
    await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: appPreferences,
        child: MediaQuery(
          data: const MediaQueryData(size: Size(1200, 1000), disableAnimations: true),
          child: Scaffold(
            body: OnboardingTour.sheetForTest(onFinish: () async => finished = true),
          ),
        ),
      ),
    ));

    // Four introduction steps, then the preference question.
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('İleri'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Nasıl çalışmayı seversin?'), findsOneWidget);
    expect(find.text('5 / 5'), findsOneWidget);
    expect(find.text('Şimdilik geç'), findsOneWidget); // skipping is a normal answer
    expect(find.textContaining('tanı ya da etiket değil'), findsOneWidget);

    // Choosing applies a preset right away; choosing again undoes it.
    final calm = kPreferencePresets.firstWhere((p) => p.id == 'calm');
    await tester.tap(find.text('Sakin Mod'));
    await tester.pump();
    expect(appPreferences.prefs.presetActive(calm), isTrue);
    await tester.tap(find.text('Sakin Mod'));
    await tester.pump();
    expect(appPreferences.prefs.presetActive(calm), isFalse);

    // The two buttons never overlap: side by side when they fit, on two
    // lines with large text (no overflow either way).
    expect(tester.takeException(), isNull);
    final skip = tester.getRect(find.text('Şimdilik geç'));
    final next = tester.getRect(find.text('Hadi başlayalım'));
    expect(next.left >= skip.right || next.top >= skip.bottom, isTrue);

    await tester.tap(find.text('Hadi başlayalım'));
    await tester.pumpAndSettle();
    expect(finished, isTrue);
  });
}
