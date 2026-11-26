import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/state/preferences.dart';

void main() {
  test('defaults match the decisions in docs/accessibility-plan.md', () {
    const p = AppPreferences.defaults;
    expect(p.reduceMotion, 'system');
    expect(p.rotateTips, false);
    expect(p.showToasts, false);
    expect(p.get('celebration'), 'full');
    expect(p.textScale, 1.0);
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
}
