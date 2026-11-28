import 'package:flutter/material.dart';
import 'dart:ui' show Tristate;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/services/speech.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/read_aloud.dart';
import 'package:frontend/widgets/tap_target.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  group('KodTapTarget', () {
    testWidgets('reachable with Tab and activated with Enter or Space', (tester) async {
      var taps = 0;
      await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Column(children: [
            const TextField(), // something to Tab away from
            KodTapTarget(onTap: () => taps++, child: const Text('Çalıştır')),
          ]),
        ),
      ));
      await tester.tap(find.byType(TextField));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      expect(taps, 2);
    });

    testWidgets('shows a focus ring only for keyboard focus', (tester) async {
      await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: KodTapTarget(onTap: () {}, child: const Text('Koda'))),
      ));
      Decoration? ring() => tester
          .widget<Container>(find.descendant(of: find.byType(KodTapTarget), matching: find.byType(Container)).first)
          .foregroundDecoration;
      expect(ring(), isNull);
      FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTraditional;
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(ring(), isNotNull);
      FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic;
    });

    testWidgets('announced as a button; icon-only buttons get their label', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Column(children: [
            KodTapTarget(label: 'Çıkış yap', onTap: () {}, child: const Icon(Icons.logout)),
            const KodTapTarget(onTap: null, child: Text('Kilitli')),
          ]),
        ),
      ));
      expect(
        tester.getSemantics(find.byIcon(Icons.logout)),
        matchesSemantics(
          label: 'Çıkış yap',
          isButton: true,
          isFocusable: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
          hasFocusAction: true,
        ),
      );
      // A locked problem card is announced as a disabled button.
      final locked = tester.getSemantics(find.text('Kilitli'));
      expect(locked.flagsCollection.isButton, isTrue);
      expect(locked.flagsCollection.isEnabled, Tristate.isFalse);
      handle.dispose();
    });
  });

  group('read aloud', () {
    test('cleans Markdown, code and emoji before speaking', () {
      expect(cleanForSpeech('**Harika!** 🎉 `printf` kullan.'), 'Harika! printf kullan.');
      expect(cleanForSpeech('Şöyle:\n```c\nint x;\n```\nTamam'), contains('(kod örneği)'));
      expect(cleanForSpeech('# Başlık'), 'Başlık');
      expect(cleanForSpeech('Look:\n```c\nint x;\n```', codeLabel: 'code example'), contains('(code example)'));
    });

    testWidgets('hidden when the setting is off', (tester) async {
      final controller = PreferencesController()..setForTest(AppPreferences.defaults);
      await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
        home: PreferencesScope(
          controller: controller,
          child: const Scaffold(body: ReadAloudButton(id: 'x', text: 'Merhaba')),
        ),
      ));
      expect(find.byType(IconButton), findsNothing);
    });

    testWidgets('hidden when the device has no Turkish voice, even if switched on', (tester) async {
      final controller = PreferencesController()
        ..setForTest(AppPreferences.defaults.withValue('readAloud', true));
      await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
        home: PreferencesScope(
          controller: controller,
          child: const Scaffold(body: ReadAloudButton(id: 'x', text: 'Merhaba')),
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.byType(IconButton), findsNothing); // test VM: no speech engine
    });
  });
}
