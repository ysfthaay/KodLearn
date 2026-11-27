// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageDescription =>
      'KodLearn\'ün dili. \"Sistem\" tarayıcının dilini izler; desteklenmiyorsa Türkçe açılır.';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get languageMenuTooltip => 'Dili değiştir';
}
