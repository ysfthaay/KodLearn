import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Accessibility preferences (docs/accessibility-plan.md).
//
// Stored on the user doc as `users/{uid}.preferences` and cached in the
// browser, so the app can follow them before sign-in and without a flash of
// animation on load.
//
// Every setting is declared once in [kPreferenceSpecs]: its default and its
// allowed values. Validation, presets and the settings page all read from
// that table, so adding a setting is a one-line change.
// ─────────────────────────────────────────────────────────────────────────────

/// One setting: its default and, for multiple-choice settings, the allowed
/// values. Booleans have no [choices].
class PreferenceSpec {
  final Object defaultValue;
  final List<Object>? choices;
  const PreferenceSpec(this.defaultValue, [this.choices]);
}

const Map<String, PreferenceSpec> kPreferenceSpecs = {
  // Language (docs/i18n-plan.md): "system" follows the browser's language.
  'language': PreferenceSpec('system', ['system', 'tr', 'en', 'de']),

  // Appearance: "system" follows the device's light/dark setting.
  'theme': PreferenceSpec('system', ['system', 'light', 'dark']),

  // Calm
  'reduceMotion': PreferenceSpec('system', ['system', 'on', 'off']),
  'calmVisuals': PreferenceSpec(false),
  'celebration': PreferenceSpec('full', ['full', 'quiet', 'off']),
  'rotateTips': PreferenceSpec(false), // calm default for everyone (decision 1)
  'textScale': PreferenceSpec(1.0, [1.0, 1.15, 1.3]),
  'lineSpacing': PreferenceSpec('normal', ['normal', 'relaxed']),
  'readingFont': PreferenceSpec(false),

  // Focus
  'editorFocus': PreferenceSpec(false),
  'simpleDashboard': PreferenceSpec(false),
  'currentLineHighlight': PreferenceSpec(true), // focus default for everyone (decision 6)
  'taskCardOpen': PreferenceSpec(true), // focus default for everyone (decision 6)
  'focusTimer': PreferenceSpec('off', ['off', '15-5', '25-5']),
  'movementReminder': PreferenceSpec(false),

  // Clarity & Koda
  'kodaTone': PreferenceSpec('warm', ['warm', 'plain']),
  'kodaLength': PreferenceSpec('normal', ['normal', 'short']),
  'progressiveHints': PreferenceSpec(false),
  'stepChecklists': PreferenceSpec(false),
  'showToasts': PreferenceSpec(false), // errors always show (decision 1)

  // Pressure
  'showStreak': PreferenceSpec(true),
  'restDays': PreferenceSpec(false),
  'showLeaderboard': PreferenceSpec(true),
  'hideMeFromLeaderboard': PreferenceSpec(false),
  'reviewDeck': PreferenceSpec(true), // on by default (lessons decision 5)
  'mistakeNotebook': PreferenceSpec(true), // private notebook (next steps, Phase 2)
  // Anonymous card counts (next steps, Phase 3): asked once, after the
  // first finished lesson; nothing is sent before a "yes".
  'shareInsights': PreferenceSpec('ask', ['ask', 'yes', 'no']),

  // Reading
  'readAloud': PreferenceSpec(false),
};

/// A preset is a bundle of settings. Applying it sets these values; turning
/// it off puts the same keys back to their defaults.
class PreferencePreset {
  final String id;
  final String title; // Turkish source; shown via [titleIn]
  final String description; // Turkish source; shown via [descriptionIn]
  final IconData icon;
  final Map<String, Object> values;
  String titleIn(AppLocalizations l) => switch (id) {
        'calm' => l.presetCalmTitle,
        'focus' => l.presetFocusTitle,
        'steps' => l.presetStepsTitle,
        _ => title,
      };

  String descriptionIn(AppLocalizations l) => switch (id) {
        'calm' => l.presetCalmDescription,
        'focus' => l.presetFocusDescription,
        'steps' => l.presetStepsDescription,
        _ => description,
      };

  const PreferencePreset({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.values,
  });
}

const List<PreferencePreset> kPreferencePresets = [
  PreferencePreset(
    id: 'calm',
    title: 'Sakin Mod',
    description: 'Hareket, video ve parıltı yok. Doğru cevapta sade bir ✓ mesajı.',
    icon: Icons.self_improvement_rounded,
    values: {
      'reduceMotion': 'on',
      'calmVisuals': true,
      'celebration': 'quiet',
      'rotateTips': false,
      'showToasts': false,
    },
  ),
  PreferencePreset(
    id: 'focus',
    title: 'Odak Modu',
    description: 'Sade editör, tek kartlık ana ekran ve bulunduğun satırın vurgusu.',
    icon: Icons.center_focus_strong_rounded,
    values: {
      'editorFocus': true,
      'simpleDashboard': true,
      'currentLineHighlight': true,
      'taskCardOpen': true,
    },
  ),
  PreferencePreset(
    id: 'steps',
    title: 'Adım Adım',
    description: 'Problemler küçük adımlara bölünür, ipuçları teker teker gelir, Koda kısa ve net konuşur.',
    icon: Icons.checklist_rounded,
    values: {
      'stepChecklists': true,
      'progressiveHints': true,
      'kodaTone': 'plain',
      'kodaLength': 'short',
    },
  ),
];

/// Immutable snapshot of all settings. Unknown keys and invalid values from
/// storage are dropped, so a bad or old document can never crash the app.
class AppPreferences {
  final Map<String, Object> _values;
  const AppPreferences._(this._values);

  static const AppPreferences defaults = AppPreferences._({});

  factory AppPreferences.fromMap(Map<dynamic, dynamic>? raw) {
    final out = <String, Object>{};
    raw?.forEach((key, value) {
      if (key is String && isValid(key, value)) out[key] = _normalize(key, value);
    });
    return AppPreferences._(out);
  }

  static bool isValid(String key, Object? value) {
    final spec = kPreferenceSpecs[key];
    if (spec == null || value == null) return false;
    if (spec.choices != null) {
      return spec.choices!.any((c) => c is num && value is num ? c == value.toDouble() : c == value);
    }
    return value.runtimeType == spec.defaultValue.runtimeType;
  }

  // Firestore and JSON may hand back 1 instead of 1.0.
  static Object _normalize(String key, Object value) =>
      kPreferenceSpecs[key]!.defaultValue is double && value is num ? value.toDouble() : value;

  Object get(String key) => _values[key] ?? kPreferenceSpecs[key]!.defaultValue;

  /// Only the values that differ from the defaults — what gets stored.
  Map<String, Object> toMap() => Map.unmodifiable(_values);

  AppPreferences withValue(String key, Object value) {
    assert(isValid(key, value), 'Invalid preference $key=$value');
    final next = Map<String, Object>.of(_values);
    if (value == kPreferenceSpecs[key]!.defaultValue) {
      next.remove(key);
    } else {
      next[key] = _normalize(key, value);
    }
    return AppPreferences._(next);
  }

  AppPreferences withValues(Map<String, Object> values) {
    var p = this;
    values.forEach((k, v) => p = p.withValue(k, v));
    return p;
  }

  bool presetActive(PreferencePreset preset) =>
      preset.values.entries.every((e) => get(e.key) == e.value);

  // ── Typed getters for the settings already in use ──
  String get reduceMotion => get('reduceMotion') as String;
  double get textScale => get('textScale') as double;
  bool get rotateTips => get('rotateTips') as bool;
  bool get showToasts => get('showToasts') as bool;
  bool get calmVisuals => get('calmVisuals') as bool;
  String get celebration => get('celebration') as String;
  bool get relaxedLineSpacing => get('lineSpacing') == 'relaxed';
  bool get readingFont => get('readingFont') as bool;
  bool get currentLineHighlight => get('currentLineHighlight') as bool;
  bool get taskCardOpen => get('taskCardOpen') as bool;
  bool get editorFocus => get('editorFocus') as bool;
  bool get simpleDashboard => get('simpleDashboard') as bool;
  String get focusTimer => get('focusTimer') as String;
  bool get movementReminder => get('movementReminder') as bool;
  bool get progressiveHints => get('progressiveHints') as bool;
  bool get stepChecklists => get('stepChecklists') as bool;
  bool get readAloud => get('readAloud') as bool;
  String get theme => get('theme') as String;
  String get language => get('language') as String;
  bool get showStreak => get('showStreak') as bool;
  bool get showLeaderboard => get('showLeaderboard') as bool;
  bool get hideMeFromLeaderboard => get('hideMeFromLeaderboard') as bool;
  bool get reviewDeck => get('reviewDeck') as bool;
  bool get mistakeNotebook => get('mistakeNotebook') as bool;
  String get shareInsights => get('shareInsights') as String;

  /// Koda's style, sent with every Koda request: {tone, length}.
  Map<String, String> get kodaStyle => {
        'tone': get('kodaTone') as String,
        'length': get('kodaLength') as String,
      };

  @override
  bool operator ==(Object other) =>
      other is AppPreferences && _sameValues(other._values, _values);

  @override
  int get hashCode => Object.hashAllUnordered(_values.entries.map((e) => Object.hash(e.key, e.value)));
}

bool _sameValues(Map<String, Object> a, Map<String, Object> b) =>
    a.length == b.length && a.entries.every((e) => b[e.key] == e.value);

/// Owns the current [AppPreferences]: loads the browser cache at startup,
/// follows the signed-in user's Firestore doc, and saves changes to both.
class PreferencesController extends ChangeNotifier {
  static const _cacheKey = 'kodlearn.preferences';

  AppPreferences _prefs = AppPreferences.defaults;
  AppPreferences get prefs => _prefs;

  SharedPreferences? _cache;
  StreamSubscription<User?>? _authSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _docSub;

  /// Loads the cached copy. Call before runApp so the first frame already
  /// uses the learner's settings.
  Future<void> init() async {
    try {
      _cache = await SharedPreferences.getInstance();
      final cached = _cache!.getString(_cacheKey);
      if (cached != null) _prefs = AppPreferences.fromMap(jsonDecode(cached) as Map);
    } catch (e) {
      debugPrint('Preferences cache unavailable: $e');
    }
    _authSub = FirebaseAuth.instance.authStateChanges().listen(_onAuthChanged);
  }

  void _onAuthChanged(User? user) {
    _docSub?.cancel();
    _docSub = null;
    if (user == null) return; // keep the cached settings for the login page
    _docSub = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .snapshots()
        .listen((snap) {
      final raw = snap.data()?['preferences'];
      // No stored settings yet: keep what this device already uses.
      if (raw is! Map) return;
      _setLocal(AppPreferences.fromMap(raw));
    }, onError: (e) => debugPrint('Preferences listen failed: $e'));
  }

  void _setLocal(AppPreferences next) {
    if (next == _prefs) return;
    _prefs = next;
    _cache?.setString(_cacheKey, jsonEncode(next.toMap()));
    notifyListeners();
  }

  /// Applies a change immediately, then saves it to the user doc.
  Future<void> update(Map<String, Object> values) async {
    _setLocal(_prefs.withValues(values));
    User? user;
    try {
      user = FirebaseAuth.instance.currentUser;
    } catch (_) {
      return; // Firebase not initialised (tests): keep the local change only.
    }
    if (user == null) return;
    try {
      // Replace the whole map so values reset to default are removed too.
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set(
        {'preferences': _prefs.toMap()},
        SetOptions(mergeFields: ['preferences']),
      );
    } catch (e) {
      debugPrint('Preferences save failed: $e');
    }
  }

  Future<void> set(String key, Object value) => update({key: value});

  /// Tests only: replace the settings without touching Firebase.
  @visibleForTesting
  void setForTest(AppPreferences prefs) => _setLocal(prefs);

  Future<void> togglePreset(PreferencePreset preset) {
    if (_prefs.presetActive(preset)) {
      return update({
        for (final k in preset.values.keys) k: kPreferenceSpecs[k]!.defaultValue,
      });
    }
    return update(preset.values);
  }

  Future<void> resetAll() => update({
        for (final e in kPreferenceSpecs.entries) e.key: e.value.defaultValue,
      });

  @override
  void dispose() {
    _authSub?.cancel();
    _docSub?.cancel();
    super.dispose();
  }
}

/// The app-wide controller. Created and initialised in main().
final PreferencesController appPreferences = PreferencesController();

/// Makes the preferences available to the widget tree and rebuilds
/// dependents when they change.
class PreferencesScope extends InheritedNotifier<PreferencesController> {
  const PreferencesScope({super.key, required PreferencesController controller, required super.child})
      : super(notifier: controller);

  /// The controller to change preferences with (the app's, outside tests).
  static PreferencesController controllerOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<PreferencesScope>()?.notifier ?? appPreferences;

  static AppPreferences of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PreferencesScope>()?.notifier?.prefs ??
      AppPreferences.defaults;

  /// Whether to skip animations: the learner's choice, or the system
  /// setting when the choice is "system".
  ///
  /// The app builder also writes this into `MediaQuery.disableAnimations`,
  /// so below it, `MediaQuery.disableAnimationsOf(context)` gives the same
  /// answer (and Flutter's own widgets that check it follow along).
  static bool reduceMotionOf(BuildContext context) =>
      effectiveReduceMotion(of(context), MediaQuery.maybeDisableAnimationsOf(context) ?? false);

  static bool effectiveReduceMotion(AppPreferences prefs, bool systemSetting) {
    switch (prefs.reduceMotion) {
      case 'on':
        return true;
      case 'off':
        return false;
      default:
        return systemSetting;
    }
  }

  /// Line height for longer reading text (Koda's replies, tips, problem
  /// text): [base] normally, at least 1.75 with relaxed line spacing.
  static double readingHeight(BuildContext context, double base) =>
      of(context).relaxedLineSpacing && base < 1.75 ? 1.75 : base;

  /// Videos and the aurora stand still with calm visuals or reduced motion:
  /// a moving background is motion the learner didn't ask for.
  static bool stillBackgroundsOf(BuildContext context) =>
      of(context).calmVisuals || reduceMotionOf(context);

  /// "full", "quiet" or "off". Confetti is motion, so with reduced motion
  /// a "full" celebration becomes "quiet".
  static String celebrationOf(BuildContext context) {
    final c = of(context).celebration;
    return c == 'full' && reduceMotionOf(context) ? 'quiet' : c;
  }
}
