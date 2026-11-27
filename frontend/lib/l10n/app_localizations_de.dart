// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageDescription =>
      'Die Sprache von KodLearn. „System“ folgt der Sprache deines Browsers, sonst Türkisch.';

  @override
  String get languageSystem => 'System';

  @override
  String get languageMenuTooltip => 'Sprache ändern';
}
