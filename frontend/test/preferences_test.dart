import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/staggered_fade_in.dart';

void main() {
  test('defaults match the decisions in docs/accessibility-plan.md', () {
    const p = AppPreferences.defaults;
    expect(p.reduceMotion, 'system');
    expect(p.rotateTips, false);
    expect(p.showToasts, false);
    expect(p.get('celebration'), 'full');
    expect(p.textScale, 1.0);
    // Odak Modu defaults for everyone (decision 6).
    expect(p.currentLineHighlight, isTrue);
    expect(p.taskCardOpen, isTrue);
    expect(p.get('editorFocus'), false);
    expect(p.get('simpleDashboard'), false);
    expect(p.toMap(), isEmpty);
  });

  test('fromMap drops unknown keys and invalid values', () {
    final p = AppPreferences.fromMap({
      'textScale': 1.3,
      'celebration': 'fireworks', // not an allowed choice
      'rotateTips': 'yes',        // wrong type
      'hackerField': true,        // unknown
      'kodaTone': 'plain',
    });
    expect(p.toMap(), {'textScale': 1.3, 'kodaTone': 'plain'});
    expect(AppPreferences.fromMap(null), AppPreferences.defaults);
  });

  test('Firestore integers are accepted for decimal settings', () {
    final p = AppPreferences.fromMap({'textScale': 1});
    expect(p.textScale, 1.0);
    expect(p.textScale, isA<double>());
  });

  test('setting a value back to its default removes it from storage', () {
    final p = AppPreferences.defaults.withValue('showToasts', true);
    expect(p.toMap(), {'showToasts': true});
    expect(p.withValue('showToasts', false).toMap(), isEmpty);
  });

  test('presets: active only when every value matches', () {
    final calm = kPreferencePresets.firstWhere((x) => x.id == 'calm');
    final on = AppPreferences.defaults.withValues(calm.values);
    expect(on.presetActive(calm), isTrue);
    expect(on.withValue('celebration', 'full').presetActive(calm), isFalse);
    expect(AppPreferences.defaults.presetActive(calm), isFalse);
  });

  test('every preset only uses valid settings', () {
    for (final preset in kPreferencePresets) {
      preset.values.forEach((k, v) {
        expect(AppPreferences.isValid(k, v), isTrue, reason: '${preset.id}: $k=$v');
      });
    }
  });

  test('every default is one of its own choices', () {
    kPreferenceSpecs.forEach((k, spec) {
      expect(AppPreferences.isValid(k, spec.defaultValue), isTrue, reason: k);
    });
  });

  test('reduce motion: "system" follows the device, on/off override it', () {
    final system = AppPreferences.defaults;
    expect(PreferencesScope.effectiveReduceMotion(system, true), isTrue);
    expect(PreferencesScope.effectiveReduceMotion(system, false), isFalse);
    final on = system.withValue('reduceMotion', 'on');
    final off = system.withValue('reduceMotion', 'off');
    expect(PreferencesScope.effectiveReduceMotion(on, false), isTrue);
    expect(PreferencesScope.effectiveReduceMotion(off, true), isFalse);
  });

  // Pumps a staggered child with the given disableAnimations value and
  // returns its opacity right after the first frame.
  Future<double> opacityAfterFirstFrame(WidgetTester tester, {required bool reduceMotion}) async {
    await tester.pumpWidget(MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: const Directionality(
        textDirection: TextDirection.ltr,
        child: StaggeredGroup(
          child: StaggeredChild(index: 3, child: Text('merhaba')),
        ),
      ),
    ));
    await tester.pump();
    final opacity = tester.widget<Opacity>(
        find.ancestor(of: find.text('merhaba'), matching: find.byType(Opacity)));
    return opacity.opacity;
  }

  testWidgets('stagger animation is skipped with reduced motion', (tester) async {
    expect(await opacityAfterFirstFrame(tester, reduceMotion: true), 1.0);
  });

  testWidgets('stagger animation still runs normally', (tester) async {
    expect(await opacityAfterFirstFrame(tester, reduceMotion: false), 0.0);
    await tester.pumpAndSettle();
  });
}
