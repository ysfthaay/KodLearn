// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get languageTitle => 'Language';

  @override
  String get languageDescription =>
      'The language KodLearn uses. \"System\" follows your browser\'s language, or Turkish if it isn\'t supported.';

  @override
  String get languageSystem => 'System';

  @override
  String get languageMenuTooltip => 'Change language';
}
