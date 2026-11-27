import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Languages (docs/i18n-plan.md). Turkish is the source and the fallback.
// Adding a language: an app_xx.arb file plus an entry here.
// ─────────────────────────────────────────────────────────────────────────────

/// (code, name in its own language). Names are never translated, so a
/// learner can always find their own language.
const kAppLanguages = [
  ('tr', 'Türkçe'),
  ('en', 'English'),
  ('de', 'Deutsch'),
];

/// Turkish first: Flutter falls back to the first supported locale when the
/// browser's language isn't one of ours.
const kSupportedLocales = [Locale('tr'), Locale('en'), Locale('de')];

/// The `language` preference as a locale: null for "system", so Flutter
/// resolves it from the browser's language list.
Locale? localeForPreference(String language) => language == 'system' ? null : Locale(language);

/// The language the app is showing right now ('tr', 'en' or 'de').
String currentLanguage(BuildContext context) => Localizations.localeOf(context).languageCode;

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Problem difficulty as shown to the learner. The stored value stays the
/// Turkish word ("Kolay", "Orta", "Zor"), which colours and filters use.
String difficultyLabel(AppLocalizations l, String difficulty) => switch (difficulty) {
      'Kolay' => l.difficultyEasy,
      'Orta' => l.difficultyMedium,
      'Zor' => l.difficultyHard,
      _ => difficulty,
    };
