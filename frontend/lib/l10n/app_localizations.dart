import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('tr'),
  ];

  /// Settings row title for the app language.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get languageTitle;

  /// Settings row description for the app language.
  ///
  /// In tr, this message translates to:
  /// **'KodLearn\'ün dili. \"Sistem\" tarayıcının dilini izler; desteklenmiyorsa Türkçe açılır.'**
  String get languageDescription;

  /// Language choice that follows the browser's language.
  ///
  /// In tr, this message translates to:
  /// **'Sistem'**
  String get languageSystem;

  /// Tooltip and screen reader label of the language menu on the login page.
  ///
  /// In tr, this message translates to:
  /// **'Dili değiştir'**
  String get languageMenuTooltip;

  /// No description provided for @backToDashboard.
  ///
  /// In tr, this message translates to:
  /// **'Dashboard\'a Dön'**
  String get backToDashboard;

  /// No description provided for @backToDashboardHint.
  ///
  /// In tr, this message translates to:
  /// **'Problemlere ve ilerlemene geri dön'**
  String get backToDashboardHint;

  /// No description provided for @readAloudStop.
  ///
  /// In tr, this message translates to:
  /// **'Okumayı durdur'**
  String get readAloudStop;

  /// No description provided for @readAloud.
  ///
  /// In tr, this message translates to:
  /// **'Sesli oku'**
  String get readAloud;

  /// No description provided for @close.
  ///
  /// In tr, this message translates to:
  /// **'Kapat'**
  String get close;

  /// No description provided for @pageDashboard.
  ///
  /// In tr, this message translates to:
  /// **'Dashboard'**
  String get pageDashboard;

  /// No description provided for @pageDashboardHint.
  ///
  /// In tr, this message translates to:
  /// **'Ana ekran'**
  String get pageDashboardHint;

  /// No description provided for @pageProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profil'**
  String get pageProfile;

  /// No description provided for @pageProfileHint.
  ///
  /// In tr, this message translates to:
  /// **'İstatistikler ve ilerleme'**
  String get pageProfileHint;

  /// No description provided for @pageAccessibility.
  ///
  /// In tr, this message translates to:
  /// **'Erişilebilirlik'**
  String get pageAccessibility;

  /// No description provided for @pageAccessibilityHint.
  ///
  /// In tr, this message translates to:
  /// **'Sakin Mod, Odak Modu, yazı boyutu ve diğer ayarlar'**
  String get pageAccessibilityHint;

  /// No description provided for @paletteSearchHint.
  ///
  /// In tr, this message translates to:
  /// **'Konu, problem veya sayfa ara…'**
  String get paletteSearchHint;

  /// No description provided for @paletteNoResults.
  ///
  /// In tr, this message translates to:
  /// **'Sonuç bulunamadı.'**
  String get paletteNoResults;

  /// No description provided for @paletteKeyMove.
  ///
  /// In tr, this message translates to:
  /// **'gez'**
  String get paletteKeyMove;

  /// No description provided for @paletteKeyOpen.
  ///
  /// In tr, this message translates to:
  /// **'aç'**
  String get paletteKeyOpen;

  /// No description provided for @paletteResultCount.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, other{{count} sonuç}}'**
  String paletteResultCount(int count);

  /// No description provided for @kindPage.
  ///
  /// In tr, this message translates to:
  /// **'Sayfa'**
  String get kindPage;

  /// No description provided for @kindTopic.
  ///
  /// In tr, this message translates to:
  /// **'Konu'**
  String get kindTopic;

  /// No description provided for @kindProblem.
  ///
  /// In tr, this message translates to:
  /// **'Problem'**
  String get kindProblem;

  /// No description provided for @difficultyEasy.
  ///
  /// In tr, this message translates to:
  /// **'Kolay'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In tr, this message translates to:
  /// **'Orta'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In tr, this message translates to:
  /// **'Zor'**
  String get difficultyHard;

  /// No description provided for @presetCalmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sakin Mod'**
  String get presetCalmTitle;

  /// No description provided for @presetCalmDescription.
  ///
  /// In tr, this message translates to:
  /// **'Hareket, video ve parıltı yok. Doğru cevapta sade bir ✓ mesajı.'**
  String get presetCalmDescription;

  /// No description provided for @presetFocusTitle.
  ///
  /// In tr, this message translates to:
  /// **'Odak Modu'**
  String get presetFocusTitle;

  /// No description provided for @presetFocusDescription.
  ///
  /// In tr, this message translates to:
  /// **'Sade editör, tek kartlık ana ekran ve bulunduğun satırın vurgusu.'**
  String get presetFocusDescription;

  /// No description provided for @presetStepsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Adım Adım'**
  String get presetStepsTitle;

  /// No description provided for @presetStepsDescription.
  ///
  /// In tr, this message translates to:
  /// **'Problemler küçük adımlara bölünür, ipuçları teker teker gelir, Koda kısa ve net konuşur.'**
  String get presetStepsDescription;

  /// No description provided for @choiceOn.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get choiceOn;

  /// No description provided for @choiceOff.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get choiceOff;

  /// No description provided for @setGroupLook.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm ve hareket'**
  String get setGroupLook;

  /// No description provided for @setTheme.
  ///
  /// In tr, this message translates to:
  /// **'Tema'**
  String get setTheme;

  /// No description provided for @setThemeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Koyu tema ışığa duyarlı gözleri dinlendirir. \"Sistem\" cihazının açık/koyu ayarını izler.'**
  String get setThemeDesc;

  /// No description provided for @choiceSystem.
  ///
  /// In tr, this message translates to:
  /// **'Sistem'**
  String get choiceSystem;

  /// No description provided for @themeLight.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In tr, this message translates to:
  /// **'Koyu'**
  String get themeDark;

  /// No description provided for @setTextSize.
  ///
  /// In tr, this message translates to:
  /// **'Yazı boyutu'**
  String get setTextSize;

  /// No description provided for @setTextSizeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Tüm sayfalardaki yazıları büyütür.'**
  String get setTextSizeDesc;

  /// No description provided for @choiceNormal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get choiceNormal;

  /// No description provided for @textLarge.
  ///
  /// In tr, this message translates to:
  /// **'Büyük'**
  String get textLarge;

  /// No description provided for @textXLarge.
  ///
  /// In tr, this message translates to:
  /// **'Çok büyük'**
  String get textXLarge;

  /// No description provided for @setReduceMotion.
  ///
  /// In tr, this message translates to:
  /// **'Hareketi azalt'**
  String get setReduceMotion;

  /// No description provided for @setReduceMotionDesc.
  ///
  /// In tr, this message translates to:
  /// **'Sayfa geçişleri, kayarak gelen kartlar, videolar ve konfeti durur. \"Sistem\" cihazının ayarını izler.'**
  String get setReduceMotionDesc;

  /// No description provided for @setCalmVisuals.
  ///
  /// In tr, this message translates to:
  /// **'Sade görünüm'**
  String get setCalmVisuals;

  /// No description provided for @setCalmVisualsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Arka plan videosu ve parıltılar olmaz, renkler yumuşar.'**
  String get setCalmVisualsDesc;

  /// No description provided for @setCelebration.
  ///
  /// In tr, this message translates to:
  /// **'Doğru cevapta kutlama'**
  String get setCelebration;

  /// No description provided for @setCelebrationDesc.
  ///
  /// In tr, this message translates to:
  /// **'Konfeti, sade bir ✓ mesajı ya da hiçbiri.'**
  String get setCelebrationDesc;

  /// No description provided for @celebrationConfetti.
  ///
  /// In tr, this message translates to:
  /// **'Konfeti'**
  String get celebrationConfetti;

  /// No description provided for @choicePlain.
  ///
  /// In tr, this message translates to:
  /// **'Sade'**
  String get choicePlain;

  /// No description provided for @setLineSpacing.
  ///
  /// In tr, this message translates to:
  /// **'Satır aralığı'**
  String get setLineSpacing;

  /// No description provided for @setLineSpacingDesc.
  ///
  /// In tr, this message translates to:
  /// **'Okumayı kolaylaştırmak için satırları açar.'**
  String get setLineSpacingDesc;

  /// No description provided for @spacingRelaxed.
  ///
  /// In tr, this message translates to:
  /// **'Geniş'**
  String get spacingRelaxed;

  /// No description provided for @setReadingFont.
  ///
  /// In tr, this message translates to:
  /// **'Okuma dostu yazı tipi'**
  String get setReadingFont;

  /// No description provided for @setReadingFontDesc.
  ///
  /// In tr, this message translates to:
  /// **'Lexend: okuma akıcılığı için tasarlanmış, harfleri daha kolay ayırt edilen bir yazı tipi.'**
  String get setReadingFontDesc;

  /// No description provided for @setGroupFocus.
  ///
  /// In tr, this message translates to:
  /// **'Odak'**
  String get setGroupFocus;

  /// No description provided for @setEditorFocus.
  ///
  /// In tr, this message translates to:
  /// **'Sade editör'**
  String get setEditorFocus;

  /// No description provided for @setEditorFocusDesc.
  ///
  /// In tr, this message translates to:
  /// **'Editör, Koda paneli kapalı açılır; yalnızca görev, kod ve terminal görünür. Koda üst çubukta bir tık uzakta.'**
  String get setEditorFocusDesc;

  /// No description provided for @setSimpleDashboard.
  ///
  /// In tr, this message translates to:
  /// **'Tek kartlık ana ekran'**
  String get setSimpleDashboard;

  /// No description provided for @setSimpleDashboardDesc.
  ///
  /// In tr, this message translates to:
  /// **'Ana ekranda yalnızca sıradaki problem büyük bir kartta gösterilir. Tüm liste bir tık uzakta.'**
  String get setSimpleDashboardDesc;

  /// No description provided for @setLineHighlight.
  ///
  /// In tr, this message translates to:
  /// **'Bulunduğun satırı vurgula'**
  String get setLineHighlight;

  /// No description provided for @setLineHighlightDesc.
  ///
  /// In tr, this message translates to:
  /// **'Editörde imlecin olduğu satır hafifçe renklenir; yerini kaybetmezsin.'**
  String get setLineHighlightDesc;

  /// No description provided for @setTaskCardOpen.
  ///
  /// In tr, this message translates to:
  /// **'Görev kartı açık başlasın'**
  String get setTaskCardOpen;

  /// No description provided for @setTaskCardOpenDesc.
  ///
  /// In tr, this message translates to:
  /// **'Editörde görev metni ve beklenen çıktı en üstte açık durur.'**
  String get setTaskCardOpenDesc;

  /// No description provided for @setFocusTimer.
  ///
  /// In tr, this message translates to:
  /// **'Odak zamanlayıcısı'**
  String get setFocusTimer;

  /// No description provided for @setFocusTimerDesc.
  ///
  /// In tr, this message translates to:
  /// **'Editörde üst çubuğa sakin bir sayaç ekler. Sen başlatırsın; dakika dakika ilerler, molada kalkmanı önerir. Durdurmanın cezası yok.'**
  String get setFocusTimerDesc;

  /// No description provided for @timer15.
  ///
  /// In tr, this message translates to:
  /// **'15 / 5 dk'**
  String get timer15;

  /// No description provided for @timer25.
  ///
  /// In tr, this message translates to:
  /// **'25 / 5 dk'**
  String get timer25;

  /// No description provided for @setMovementReminder.
  ///
  /// In tr, this message translates to:
  /// **'Hareket molası hatırlatıcısı'**
  String get setMovementReminder;

  /// No description provided for @setMovementReminderDesc.
  ///
  /// In tr, this message translates to:
  /// **'40 dakika kesintisiz kod yazınca kısa bir mola önerir. 5 dakikalık ara molayı sıfırlar.'**
  String get setMovementReminderDesc;

  /// No description provided for @setGroupKoda.
  ///
  /// In tr, this message translates to:
  /// **'Koda ve ipuçları'**
  String get setGroupKoda;

  /// No description provided for @setKodaTone.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'nın üslubu'**
  String get setKodaTone;

  /// No description provided for @setKodaToneDesc.
  ///
  /// In tr, this message translates to:
  /// **'Sade: kısa, düz, somut cümleler; emoji, deyim ya da abartılı övgü yok. Sıcak: cesaretlendirici öğretmen.'**
  String get setKodaToneDesc;

  /// No description provided for @toneWarm.
  ///
  /// In tr, this message translates to:
  /// **'Sıcak'**
  String get toneWarm;

  /// No description provided for @tonePlain.
  ///
  /// In tr, this message translates to:
  /// **'Sade'**
  String get tonePlain;

  /// No description provided for @setKodaLength.
  ///
  /// In tr, this message translates to:
  /// **'Cevap uzunluğu'**
  String get setKodaLength;

  /// No description provided for @setKodaLengthDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kısa: en fazla 2–3 cümle.'**
  String get setKodaLengthDesc;

  /// No description provided for @lengthShort.
  ///
  /// In tr, this message translates to:
  /// **'Kısa'**
  String get lengthShort;

  /// No description provided for @setProgressiveHints.
  ///
  /// In tr, this message translates to:
  /// **'İpuçları teker teker'**
  String get setProgressiveHints;

  /// No description provided for @setProgressiveHintsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Önce yönlendirme, sonra satır, sonra neyin yanlış olduğu. Kodu hiç vermez; sonrakini sen istersin.'**
  String get setProgressiveHintsDesc;

  /// No description provided for @setStepChecklists.
  ///
  /// In tr, this message translates to:
  /// **'Adım adım problemler'**
  String get setStepChecklists;

  /// No description provided for @setStepChecklistsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Görev kartında problem 3-5 küçük adıma bölünür; işaretledikçe ilerleme çubuğu dolar. Koda sıradaki adıma odaklanır.'**
  String get setStepChecklistsDesc;

  /// No description provided for @setShowToasts.
  ///
  /// In tr, this message translates to:
  /// **'Bilgi mesajları'**
  String get setShowToasts;

  /// No description provided for @setShowToastsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Örneğin \"Son oturum\" bildirimi. Hata mesajları her zaman gösterilir.'**
  String get setShowToastsDesc;

  /// No description provided for @setRotateTips.
  ///
  /// In tr, this message translates to:
  /// **'İpucu kartı kendiliğinden değişsin'**
  String get setRotateTips;

  /// No description provided for @setRotateTipsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kapalıyken ipucu sen istediğinde değişir.'**
  String get setRotateTipsDesc;

  /// No description provided for @setGroupPressure.
  ///
  /// In tr, this message translates to:
  /// **'Baskıyı azalt'**
  String get setGroupPressure;

  /// No description provided for @setShowStreak.
  ///
  /// In tr, this message translates to:
  /// **'Günlük seriyi göster'**
  String get setShowStreak;

  /// No description provided for @setShowStreakDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kapalıyken seri sayacı ve gün noktaları görünmez.'**
  String get setShowStreakDesc;

  /// No description provided for @setRestDays.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenme günü'**
  String get setRestDays;

  /// No description provided for @setRestDaysDesc.
  ///
  /// In tr, this message translates to:
  /// **'Haftada bir gün ara vermek seriyi bozmaz. O gün haftalık satırda ay simgesiyle görünür.'**
  String get setRestDaysDesc;

  /// No description provided for @setShowLeaderboard.
  ///
  /// In tr, this message translates to:
  /// **'Liderlik tablosunu göster'**
  String get setShowLeaderboard;

  /// No description provided for @setShowLeaderboardDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kapalıyken sıralama kartı görünmez.'**
  String get setShowLeaderboardDesc;

  /// No description provided for @setHideMe.
  ///
  /// In tr, this message translates to:
  /// **'Beni sıralamada gösterme'**
  String get setHideMe;

  /// No description provided for @setHideMeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Adın liderlik tablosunda kimseye görünmez; sıralama senden sonrakilerle devam eder.'**
  String get setHideMeDesc;

  /// No description provided for @setGroupReading.
  ///
  /// In tr, this message translates to:
  /// **'Okuma'**
  String get setGroupReading;

  /// No description provided for @setReadAloud.
  ///
  /// In tr, this message translates to:
  /// **'Sesli okuma'**
  String get setReadAloud;

  /// No description provided for @setReadAloudDesc.
  ///
  /// In tr, this message translates to:
  /// **'Görev metninin ve Koda\'nın cevaplarının yanına bir hoparlör düğmesi ekler; tarayıcının Türkçe sesiyle okur. Metin cihazından çıkmaz. Cihazında Türkçe ses yoksa düğme görünmez.'**
  String get setReadAloudDesc;

  /// No description provided for @setBannerSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'KodLearn\'ü sana uygun hâle getir. Değişiklikler hemen uygulanır.'**
  String get setBannerSubtitle;

  /// No description provided for @setResetDefaults.
  ///
  /// In tr, this message translates to:
  /// **'Varsayılanlara dön'**
  String get setResetDefaults;

  /// No description provided for @setActiveModes.
  ///
  /// In tr, this message translates to:
  /// **'Açık modlar'**
  String get setActiveModes;

  /// No description provided for @none.
  ///
  /// In tr, this message translates to:
  /// **'Yok'**
  String get none;

  /// No description provided for @setChangedCount.
  ///
  /// In tr, this message translates to:
  /// **'Değişen ayar'**
  String get setChangedCount;

  /// No description provided for @setDefault.
  ///
  /// In tr, this message translates to:
  /// **'Varsayılan'**
  String get setDefault;

  /// No description provided for @setSettings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get setSettings;

  /// No description provided for @setSettingsHint.
  ///
  /// In tr, this message translates to:
  /// **'Hazır modlar ve tüm erişilebilirlik ayarları'**
  String get setSettingsHint;

  /// No description provided for @setResetBody.
  ///
  /// In tr, this message translates to:
  /// **'Tüm erişilebilirlik ayarların ilk hâline döner.'**
  String get setResetBody;

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get cancel;

  /// No description provided for @setReset.
  ///
  /// In tr, this message translates to:
  /// **'Sıfırla'**
  String get setReset;

  /// No description provided for @setPresets.
  ///
  /// In tr, this message translates to:
  /// **'Hazır Modlar'**
  String get setPresets;

  /// No description provided for @setPresetsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Bir mod birkaç ayarı birlikte açar. İstediğin kadar modu birleştirebilir, sonra tek tek değiştirebilirsin.'**
  String get setPresetsDesc;

  /// No description provided for @presetBadgeOn.
  ///
  /// In tr, this message translates to:
  /// **'AÇIK'**
  String get presetBadgeOn;

  /// No description provided for @presetBadge.
  ///
  /// In tr, this message translates to:
  /// **'HAZIR MOD'**
  String get presetBadge;

  /// No description provided for @setGroupChanged.
  ///
  /// In tr, this message translates to:
  /// **'{count} değişti'**
  String setGroupChanged(int count);

  /// No description provided for @comingSoon.
  ///
  /// In tr, this message translates to:
  /// **'Yakında'**
  String get comingSoon;

  /// No description provided for @setChangedTitle.
  ///
  /// In tr, this message translates to:
  /// **'Değişen Ayarlar'**
  String get setChangedTitle;

  /// No description provided for @setAllDefault.
  ///
  /// In tr, this message translates to:
  /// **'Tüm ayarlar varsayılan.'**
  String get setAllDefault;

  /// No description provided for @ready.
  ///
  /// In tr, this message translates to:
  /// **'Hazır'**
  String get ready;

  /// No description provided for @setComingSoonDesc.
  ///
  /// In tr, this message translates to:
  /// **'\"Yakında\" yazan {count} ayar henüz hazır değil. Bir mod seçersen onlar da kaydedilir ve hazır olduklarında kendiliğinden çalışır.'**
  String setComingSoonDesc(int count);

  /// No description provided for @setShortcut.
  ///
  /// In tr, this message translates to:
  /// **'Kısayol'**
  String get setShortcut;

  /// No description provided for @setShortcutDesc.
  ///
  /// In tr, this message translates to:
  /// **'Her sayfadan bu ekrana gelmek için kısayola bas ve \"Erişilebilirlik\" yaz.'**
  String get setShortcutDesc;

  /// No description provided for @authFillAll.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen tüm alanları doldurun.'**
  String get authFillAll;

  /// No description provided for @authEmailPasswordEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Email ve şifre boş olamaz.'**
  String get authEmailPasswordEmpty;

  /// No description provided for @errorGeneric.
  ///
  /// In tr, this message translates to:
  /// **'Bir hata oluştu.'**
  String get errorGeneric;

  /// No description provided for @authEnterEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresi gir.'**
  String get authEnterEmail;

  /// No description provided for @authInvalidEmail.
  ///
  /// In tr, this message translates to:
  /// **'Geçersiz e-posta adresi.'**
  String get authInvalidEmail;

  /// No description provided for @authTooMany.
  ///
  /// In tr, this message translates to:
  /// **'Çok sık deneme yapıldı. Birkaç dakika sonra tekrar dene.'**
  String get authTooMany;

  /// No description provided for @errorConnection.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı hatası.'**
  String get errorConnection;

  /// No description provided for @authRegisterTitle.
  ///
  /// In tr, this message translates to:
  /// **'Aramıza Katıl'**
  String get authRegisterTitle;

  /// No description provided for @authLoginTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Hoş Geldin'**
  String get authLoginTitle;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'KodLearn\'de yeni bir hesap oluştur'**
  String get authRegisterSubtitle;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'KodLearn\'e giriş yap'**
  String get authLoginSubtitle;

  /// No description provided for @authFirstName.
  ///
  /// In tr, this message translates to:
  /// **'Ad'**
  String get authFirstName;

  /// No description provided for @authLastName.
  ///
  /// In tr, this message translates to:
  /// **'Soyad'**
  String get authLastName;

  /// No description provided for @authEmail.
  ///
  /// In tr, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get authPassword;

  /// No description provided for @authForgotLink.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi unuttum?'**
  String get authForgotLink;

  /// No description provided for @authRegister.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get authRegister;

  /// No description provided for @authLogin.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get authLogin;

  /// No description provided for @authHaveAccount.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabın var mı? '**
  String get authHaveAccount;

  /// No description provided for @authNoAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın yok mu? '**
  String get authNoAccount;

  /// No description provided for @authForgotTitle.
  ///
  /// In tr, this message translates to:
  /// **'Şifreni mi Unuttun?'**
  String get authForgotTitle;

  /// No description provided for @authForgotBody.
  ///
  /// In tr, this message translates to:
  /// **'Hesabına bağlı e-posta adresini gir; sıfırlama bağlantısını oraya göndereceğiz.'**
  String get authForgotBody;

  /// No description provided for @authSendLink.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı Gönder'**
  String get authSendLink;

  /// No description provided for @authRemembered.
  ///
  /// In tr, this message translates to:
  /// **'Hatırladın mı? '**
  String get authRemembered;

  /// No description provided for @authSentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantıyı Gönderdik'**
  String get authSentTitle;

  /// No description provided for @authBackToLogin.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Ekranına Dön'**
  String get authBackToLogin;

  /// No description provided for @heroBadge.
  ///
  /// In tr, this message translates to:
  /// **'C ile sıfırdan ileri seviyeye'**
  String get heroBadge;

  /// No description provided for @heroSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Adım adım problemler, anlık geri bildirim ve seninle birlikte büyüyen bir yolculuk.'**
  String get heroSubtitle;

  /// No description provided for @back.
  ///
  /// In tr, this message translates to:
  /// **'Geri'**
  String get back;

  /// No description provided for @authShowPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifreyi göster'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifreyi gizle'**
  String get authHidePassword;

  /// No description provided for @verifyNotYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz doğrulanmamış görünüyor — mailindeki linke tıkladığından emin ol.'**
  String get verifyNotYet;

  /// No description provided for @verifyResent.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulama maili tekrar gönderildi.'**
  String get verifyResent;

  /// No description provided for @verifyTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-postanı Doğrula'**
  String get verifyTitle;

  /// No description provided for @verifySentTo.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulama bağlantısını şu adrese gönderdik:'**
  String get verifySentTo;

  /// No description provided for @verifyChecking.
  ///
  /// In tr, this message translates to:
  /// **'Kontrol ediliyor…'**
  String get verifyChecking;

  /// No description provided for @verifyDone.
  ///
  /// In tr, this message translates to:
  /// **'Doğruladım, kontrol et'**
  String get verifyDone;

  /// No description provided for @verifyResend.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar gönder'**
  String get verifyResend;

  /// No description provided for @signOut.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış yap'**
  String get signOut;

  /// No description provided for @tourLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tanıtım turu'**
  String get tourLabel;

  /// No description provided for @tourStepOf.
  ///
  /// In tr, this message translates to:
  /// **'{step} / {total}'**
  String tourStepOf(int step, int total);

  /// No description provided for @tourSkipForNow.
  ///
  /// In tr, this message translates to:
  /// **'Şimdilik geç'**
  String get tourSkipForNow;

  /// No description provided for @tourSkip.
  ///
  /// In tr, this message translates to:
  /// **'Atla'**
  String get tourSkip;

  /// No description provided for @tourStart.
  ///
  /// In tr, this message translates to:
  /// **'Hadi başlayalım'**
  String get tourStart;

  /// No description provided for @tourNext.
  ///
  /// In tr, this message translates to:
  /// **'İleri'**
  String get tourNext;

  /// No description provided for @authSentBefore.
  ///
  /// In tr, this message translates to:
  /// **'Şifre sıfırlama bağlantısını '**
  String get authSentBefore;

  /// No description provided for @authSentYourEmail.
  ///
  /// In tr, this message translates to:
  /// **'e-posta adresine'**
  String get authSentYourEmail;

  /// No description provided for @authSentAfter.
  ///
  /// In tr, this message translates to:
  /// **' gönderdik. Mailini kontrol ederek yeni bir şifre belirleyebilirsin.'**
  String get authSentAfter;

  /// No description provided for @heroLine1.
  ///
  /// In tr, this message translates to:
  /// **'Kodlama dünyasını\nkeşfet, geleceğini\n'**
  String get heroLine1;

  /// No description provided for @heroLine2.
  ///
  /// In tr, this message translates to:
  /// **'şekillendir.'**
  String get heroLine2;

  /// No description provided for @verifyHowTo.
  ///
  /// In tr, this message translates to:
  /// **'Mailindeki linke tıkladıktan sonra \"Doğruladım\" butonuna bas — doğrulamayı algıladığımızda otomatik devam edeceğiz.'**
  String get verifyHowTo;

  /// No description provided for @tourTopicsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Konuları keşfet'**
  String get tourTopicsTitle;

  /// No description provided for @tourTopicsBody.
  ///
  /// In tr, this message translates to:
  /// **'Sol kenardaki \'C Programlama\' menüsünden bölümleri açabilir, her konunun teori sayfasına gidebilirsin.'**
  String get tourTopicsBody;

  /// No description provided for @tourTopicsHighlight.
  ///
  /// In tr, this message translates to:
  /// **'Bu menüden konuları keşfet'**
  String get tourTopicsHighlight;

  /// No description provided for @tourProblemsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Problemleri çöz'**
  String get tourProblemsTitle;

  /// No description provided for @tourProblemsBody.
  ///
  /// In tr, this message translates to:
  /// **'Merkezdeki problem listesinden seçtiğin soruyu açıp editörde C kodunu yaz. Her doğru cevap puan kazandırır.'**
  String get tourProblemsBody;

  /// No description provided for @tourProblemsHighlight.
  ///
  /// In tr, this message translates to:
  /// **'Problemleri buradan çöz'**
  String get tourProblemsHighlight;

  /// No description provided for @tourKodaTitle.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'ya sor'**
  String get tourKodaTitle;

  /// No description provided for @tourKodaBody.
  ///
  /// In tr, this message translates to:
  /// **'Editörde takılırsan sağdaki Koda asistanına soru sorabilir, \'İpucu Al\' butonuyla satır bazında ipucu isteyebilirsin.'**
  String get tourKodaBody;

  /// No description provided for @tourKodaHighlight.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'ya soru sor'**
  String get tourKodaHighlight;

  /// No description provided for @tourStreakTitle.
  ///
  /// In tr, this message translates to:
  /// **'Serini koru'**
  String get tourStreakTitle;

  /// No description provided for @tourStreakBody.
  ///
  /// In tr, this message translates to:
  /// **'Her gün uğradığında günlük seri büyür. Sağ kenardaki ateş simgesi kaç gün üst üste çalıştığını gösterir.'**
  String get tourStreakBody;

  /// No description provided for @tourStreakHighlight.
  ///
  /// In tr, this message translates to:
  /// **'Kazandıkça seri büyür'**
  String get tourStreakHighlight;

  /// No description provided for @tourModesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Nasıl çalışmayı seversin?'**
  String get tourModesTitle;

  /// No description provided for @tourModesBody.
  ///
  /// In tr, this message translates to:
  /// **'İstersen bir ya da birkaç mod seç; hemen uygulanır. Bunlar bir tanı ya da etiket değil, yalnızca KodLearn\'ün görünüşünü ve davranışını değiştirir. Erişilebilirlik sayfasından istediğin zaman değiştirebilirsin.'**
  String get tourModesBody;

  /// No description provided for @tourModesHighlight.
  ///
  /// In tr, this message translates to:
  /// **'Seçmek tamamen isteğe bağlı'**
  String get tourModesHighlight;

  /// No description provided for @levelBeginner.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç'**
  String get levelBeginner;

  /// No description provided for @levelIntermediate.
  ///
  /// In tr, this message translates to:
  /// **'Orta Seviye'**
  String get levelIntermediate;

  /// No description provided for @levelAdvanced.
  ///
  /// In tr, this message translates to:
  /// **'İleri Seviye'**
  String get levelAdvanced;

  /// No description provided for @pointsShort.
  ///
  /// In tr, this message translates to:
  /// **'{score} p'**
  String pointsShort(int score);

  /// No description provided for @courseTitle.
  ///
  /// In tr, this message translates to:
  /// **'C Programlama'**
  String get courseTitle;

  /// No description provided for @filters.
  ///
  /// In tr, this message translates to:
  /// **'Filtreler'**
  String get filters;

  /// No description provided for @filterCompleted.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlandı'**
  String get filterCompleted;

  /// No description provided for @filterLocked.
  ///
  /// In tr, this message translates to:
  /// **'Kilitli'**
  String get filterLocked;

  /// No description provided for @currentLevel.
  ///
  /// In tr, this message translates to:
  /// **'Mevcut Seviye'**
  String get currentLevel;

  /// No description provided for @completedCount.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlanan'**
  String get completedCount;

  /// No description provided for @showAllProblems.
  ///
  /// In tr, this message translates to:
  /// **'Tüm problemleri göster'**
  String get showAllProblems;

  /// No description provided for @backToNextStep.
  ///
  /// In tr, this message translates to:
  /// **'Sıradaki adıma dön'**
  String get backToNextStep;

  /// No description provided for @problems.
  ///
  /// In tr, this message translates to:
  /// **'Problemler'**
  String get problems;

  /// No description provided for @noProblemsInChapter.
  ///
  /// In tr, this message translates to:
  /// **'Bu bölüme ait problem bulunamadı.'**
  String get noProblemsInChapter;

  /// No description provided for @streakTitle.
  ///
  /// In tr, this message translates to:
  /// **'🔥 {days} Günlük Seri'**
  String streakTitle(int days);

  /// No description provided for @restDay.
  ///
  /// In tr, this message translates to:
  /// **'Dinlenme günü'**
  String get restDay;

  /// No description provided for @restDayYesterday.
  ///
  /// In tr, this message translates to:
  /// **'Dün dinlenme günündü; serin korundu.'**
  String get restDayYesterday;

  /// No description provided for @kodaTipTitle.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'dan İpucu'**
  String get kodaTipTitle;

  /// No description provided for @nextTip.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki ipucu'**
  String get nextTip;

  /// No description provided for @quickReference.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Hatırlatıcı'**
  String get quickReference;

  /// No description provided for @leaderboard.
  ///
  /// In tr, this message translates to:
  /// **'Liderlik Tablosu'**
  String get leaderboard;

  /// No description provided for @noDataYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz veri yok.'**
  String get noDataYet;

  /// No description provided for @hiddenFromRanking.
  ///
  /// In tr, this message translates to:
  /// **'Sen sıralamada görünmüyorsun.'**
  String get hiddenFromRanking;

  /// No description provided for @lockedChapter.
  ///
  /// In tr, this message translates to:
  /// **'Kilitli Bölüm'**
  String get lockedChapter;

  /// No description provided for @quickTip1.
  ///
  /// In tr, this message translates to:
  /// **'C programlamada pointerlar bellek yönetiminin temelidir. Verinin adresini tutarlar.'**
  String get quickTip1;

  /// No description provided for @quickTip2.
  ///
  /// In tr, this message translates to:
  /// **'`scanf` kullanırken değişkenin adresini (&) vermeyi unutma.'**
  String get quickTip2;

  /// No description provided for @quickTip3.
  ///
  /// In tr, this message translates to:
  /// **'`malloc` ile aldığın belleği `free` ile mutlaka geri ver.'**
  String get quickTip3;

  /// No description provided for @quickTip4.
  ///
  /// In tr, this message translates to:
  /// **'Dizi adı, dizinin ilk elemanına işaret eden bir pointer gibi davranır.'**
  String get quickTip4;

  /// No description provided for @quickTip5.
  ///
  /// In tr, this message translates to:
  /// **'String\'lerin sonunda \'\\0\' (null terminator) karakteri vardır.'**
  String get quickTip5;

  /// No description provided for @quickTip6.
  ///
  /// In tr, this message translates to:
  /// **'Fonksiyona pointer geçerek değişkeni doğrudan değiştirebilirsin.'**
  String get quickTip6;

  /// No description provided for @quickTip7.
  ///
  /// In tr, this message translates to:
  /// **'`const` ile pointer\'ın işaret ettiği değeri salt-okunur yapabilirsin.'**
  String get quickTip7;

  /// No description provided for @quickTip8.
  ///
  /// In tr, this message translates to:
  /// **'`printf`\'te yanlış format tutucusu kullanmak (örn. %d yerine %f) tanımsız davranıştır.'**
  String get quickTip8;

  /// No description provided for @quickTip9.
  ///
  /// In tr, this message translates to:
  /// **'`switch-case`\'de her case sonuna `break` koymayı unutma, yoksa fall-through olur.'**
  String get quickTip9;

  /// No description provided for @quickTip10.
  ///
  /// In tr, this message translates to:
  /// **'Struct\'lar ilişkili verileri tek bir tip altında toplamak için kullanılır.'**
  String get quickTip10;

  /// One letter per weekday, Monday first, comma-separated (exactly 7).
  ///
  /// In tr, this message translates to:
  /// **'P,S,Ç,P,C,C,P'**
  String get weekdayLetters;

  /// No description provided for @topicExplanationSoon.
  ///
  /// In tr, this message translates to:
  /// **'Bu konunun ayrıntılı açıklaması yakında burada olacak. Temel kavramlar, sentaks ve C dilindeki kullanımı adım adım anlatılacak.'**
  String get topicExplanationSoon;

  /// No description provided for @topicWalkthroughSoon.
  ///
  /// In tr, this message translates to:
  /// **'Bu bölüme yakında çoklu adımlı, görsel destekli bir anlatım eklenecek. Şimdilik bir yer tutucu.'**
  String get topicWalkthroughSoon;

  /// No description provided for @topicCodeSoon.
  ///
  /// In tr, this message translates to:
  /// **'Örnek kod bloğu yakında buraya eklenecek.'**
  String get topicCodeSoon;

  /// No description provided for @topicExplanation.
  ///
  /// In tr, this message translates to:
  /// **'Konu Açıklaması'**
  String get topicExplanation;

  /// No description provided for @topicExampleCode.
  ///
  /// In tr, this message translates to:
  /// **'Örnek Kod'**
  String get topicExampleCode;

  /// No description provided for @topicWalkthrough.
  ///
  /// In tr, this message translates to:
  /// **'Detaylı Anlatım'**
  String get topicWalkthrough;

  /// No description provided for @topicId.
  ///
  /// In tr, this message translates to:
  /// **'Konu Kimliği'**
  String get topicId;

  /// No description provided for @topicPracticeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Pratik yapmaya hazır mısın?'**
  String get topicPracticeTitle;

  /// No description provided for @topicPracticeBody.
  ///
  /// In tr, this message translates to:
  /// **'Dashboard\'daki problemlerle bu konuyu pekiştir.'**
  String get topicPracticeBody;

  /// No description provided for @topicNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Konu bulunamadı'**
  String get topicNotFound;

  /// No description provided for @topicNotFoundBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu kimlikte bir konu yok: \"{id}\".'**
  String topicNotFoundBody(String id);

  /// No description provided for @profileNoAccess.
  ///
  /// In tr, this message translates to:
  /// **'Profil verilerine erişim izni yok.'**
  String get profileNoAccess;

  /// No description provided for @profileLoadFailed.
  ///
  /// In tr, this message translates to:
  /// **'Profil yüklenemedi. Bağlantını kontrol edip tekrar dene.'**
  String get profileLoadFailed;

  /// No description provided for @tryAgain.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Dene'**
  String get tryAgain;

  /// No description provided for @profileEdit.
  ///
  /// In tr, this message translates to:
  /// **'Profili Düzenle'**
  String get profileEdit;

  /// No description provided for @profileDeleteMine.
  ///
  /// In tr, this message translates to:
  /// **'Hesabımı Sil'**
  String get profileDeleteMine;

  /// No description provided for @save.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get save;

  /// No description provided for @profileDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Sil'**
  String get profileDeleteTitle;

  /// No description provided for @profileDeleteBody.
  ///
  /// In tr, this message translates to:
  /// **'Hesabını silmek istediğine emin misin? Bu işlem geri alınamaz.'**
  String get profileDeleteBody;

  /// No description provided for @profileDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Evet, Sil'**
  String get profileDeleteConfirm;

  /// No description provided for @profileDeleteFailed.
  ///
  /// In tr, this message translates to:
  /// **'Hesap silinemedi. Çıkış yapıp tekrar giriş yaptıktan sonra dene.'**
  String get profileDeleteFailed;

  /// No description provided for @problemsDoneOf.
  ///
  /// In tr, this message translates to:
  /// **'{done} / {total} problem'**
  String problemsDoneOf(int done, int total);

  /// No description provided for @chapterDone.
  ///
  /// In tr, this message translates to:
  /// **'✓ Tamam'**
  String get chapterDone;

  /// No description provided for @overallProgress.
  ///
  /// In tr, this message translates to:
  /// **'Genel İlerleme'**
  String get overallProgress;

  /// No description provided for @overallProgressLabel.
  ///
  /// In tr, this message translates to:
  /// **'Genel ilerleme yüzde {percent}'**
  String overallProgressLabel(int percent);

  /// No description provided for @difficultySplit.
  ///
  /// In tr, this message translates to:
  /// **'Zorluk Dağılımı'**
  String get difficultySplit;

  /// No description provided for @difficultyDoneLabel.
  ///
  /// In tr, this message translates to:
  /// **'{difficulty}: {done} / {total} tamamlandı'**
  String difficultyDoneLabel(String difficulty, int done, int total);

  /// No description provided for @recentlyCompleted.
  ///
  /// In tr, this message translates to:
  /// **'Son Tamamlananlar'**
  String get recentlyCompleted;

  /// No description provided for @noCompletedYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz tamamlanan problem yok.'**
  String get noCompletedYet;

  /// No description provided for @myProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profilim'**
  String get myProfile;

  /// No description provided for @totalScore.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Puan'**
  String get totalScore;

  /// No description provided for @dailyStreak.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Seri'**
  String get dailyStreak;

  /// No description provided for @daysCount.
  ///
  /// In tr, this message translates to:
  /// **'{days} gün'**
  String daysCount(int days);

  /// No description provided for @progress.
  ///
  /// In tr, this message translates to:
  /// **'İlerleme'**
  String get progress;

  /// No description provided for @progressHint.
  ///
  /// In tr, this message translates to:
  /// **'Aktiviten ve bölüm bölüm ilerlemen'**
  String get progressHint;

  /// No description provided for @chapterProgress.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm İlerlemesi'**
  String get chapterProgress;

  /// No description provided for @activity.
  ///
  /// In tr, this message translates to:
  /// **'Aktivite'**
  String get activity;

  /// No description provided for @activityLastYear.
  ///
  /// In tr, this message translates to:
  /// **'Son 12 ay · {count} aktivite'**
  String activityLastYear(int count);

  /// No description provided for @activityOnDay.
  ///
  /// In tr, this message translates to:
  /// **'{date} • {count} aktivite'**
  String activityOnDay(String date, int count);

  /// No description provided for @activityLess.
  ///
  /// In tr, this message translates to:
  /// **'Az'**
  String get activityLess;

  /// No description provided for @activityMore.
  ///
  /// In tr, this message translates to:
  /// **'Çok'**
  String get activityMore;

  /// No description provided for @diffNoOutput.
  ///
  /// In tr, this message translates to:
  /// **'Programın hiçbir şey yazdırmadı.'**
  String get diffNoOutput;

  /// No description provided for @diffSlightly.
  ///
  /// In tr, this message translates to:
  /// **'Çıktın beklenenden biraz farklı.'**
  String get diffSlightly;

  /// No description provided for @diffOneLine.
  ///
  /// In tr, this message translates to:
  /// **'{line}. satırda fark var.'**
  String diffOneLine(int line);

  /// No description provided for @diffManyLines.
  ///
  /// In tr, this message translates to:
  /// **'{count} satırda fark var, ilki {line}. satırda.'**
  String diffManyLines(int count, int line);

  /// No description provided for @diffMissing.
  ///
  /// In tr, this message translates to:
  /// **'Çıktında {count} satır eksik.'**
  String diffMissing(int count);

  /// No description provided for @diffExtra.
  ///
  /// In tr, this message translates to:
  /// **'Çıktında fazladan {count} satır var.'**
  String diffExtra(int count);

  /// No description provided for @diffAlmost.
  ///
  /// In tr, this message translates to:
  /// **'Neredeyse! '**
  String get diffAlmost;

  /// No description provided for @diffExtraAtEnd.
  ///
  /// In tr, this message translates to:
  /// **'Satırın sonunda fazladan {text} var.'**
  String diffExtraAtEnd(String text);

  /// No description provided for @diffMissingAtEnd.
  ///
  /// In tr, this message translates to:
  /// **'Satırın sonunda {text} eksik.'**
  String diffMissingAtEnd(String text);

  /// No description provided for @diffMissingSpace.
  ///
  /// In tr, this message translates to:
  /// **'{col}. karakterde boşluk eksik.'**
  String diffMissingSpace(int col);

  /// No description provided for @diffExtraSpace.
  ///
  /// In tr, this message translates to:
  /// **'{col}. karakterde fazladan boşluk var.'**
  String diffExtraSpace(int col);

  /// No description provided for @diffWrongChar.
  ///
  /// In tr, this message translates to:
  /// **'{col}. karakterde {expected} yerine {actual} var.'**
  String diffWrongChar(int col, String expected, String actual);

  /// No description provided for @diffSpaceWord.
  ///
  /// In tr, this message translates to:
  /// **'boşluk'**
  String get diffSpaceWord;

  /// No description provided for @taskLoading.
  ///
  /// In tr, this message translates to:
  /// **'Görev yükleniyor…'**
  String get taskLoading;

  /// No description provided for @taskHide.
  ///
  /// In tr, this message translates to:
  /// **'Görevi gizle'**
  String get taskHide;

  /// No description provided for @taskShow.
  ///
  /// In tr, this message translates to:
  /// **'Görevi göster'**
  String get taskShow;

  /// No description provided for @task.
  ///
  /// In tr, this message translates to:
  /// **'Görev'**
  String get task;

  /// No description provided for @hide.
  ///
  /// In tr, this message translates to:
  /// **'Gizle'**
  String get hide;

  /// No description provided for @show.
  ///
  /// In tr, this message translates to:
  /// **'Göster'**
  String get show;

  /// No description provided for @taskReadAloud.
  ///
  /// In tr, this message translates to:
  /// **'{task} Beklenen çıktı: {output}.'**
  String taskReadAloud(String task, String output);

  /// No description provided for @expectedOutput.
  ///
  /// In tr, this message translates to:
  /// **'Beklenen çıktı'**
  String get expectedOutput;

  /// No description provided for @taskShowWithSteps.
  ///
  /// In tr, this message translates to:
  /// **'Görevi göster, {progress} adım'**
  String taskShowWithSteps(String progress);

  /// No description provided for @steps.
  ///
  /// In tr, this message translates to:
  /// **'Adımlar'**
  String get steps;

  /// No description provided for @stepsAllDone.
  ///
  /// In tr, this message translates to:
  /// **'Tüm adımlar tamam'**
  String get stepsAllDone;

  /// No description provided for @stepsCount.
  ///
  /// In tr, this message translates to:
  /// **'{done}/{total} adım'**
  String stepsCount(int done, int total);

  /// No description provided for @stepsProgressLabel.
  ///
  /// In tr, this message translates to:
  /// **'Adım ilerlemesi: {done} / {total}'**
  String stepsProgressLabel(int done, int total);

  /// No description provided for @statusIdleWithTask.
  ///
  /// In tr, this message translates to:
  /// **'Kodunu yaz ve Çalıştır\'a bas. Beklenen çıktı Görev kartında.'**
  String get statusIdleWithTask;

  /// No description provided for @statusIdle.
  ///
  /// In tr, this message translates to:
  /// **'Kodunu yaz ve Çalıştır\'a bas.'**
  String get statusIdle;

  /// No description provided for @statusRunning.
  ///
  /// In tr, this message translates to:
  /// **'Program çalışıyor…'**
  String get statusRunning;

  /// No description provided for @statusGrading.
  ///
  /// In tr, this message translates to:
  /// **'Çıktın kontrol ediliyor…'**
  String get statusGrading;

  /// No description provided for @statusGradeFailed.
  ///
  /// In tr, this message translates to:
  /// **'Kodun değerlendirilemedi. Tekrar çalıştırmayı dene.'**
  String get statusGradeFailed;

  /// No description provided for @statusLookAtLine.
  ///
  /// In tr, this message translates to:
  /// **' {line}. satıra bak.'**
  String statusLookAtLine(int line);

  /// No description provided for @statusCompileError.
  ///
  /// In tr, this message translates to:
  /// **'Kod henüz derlenmiyor.{where} Derleyicinin mesajı terminalde.'**
  String statusCompileError(String where);

  /// No description provided for @terminal.
  ///
  /// In tr, this message translates to:
  /// **'Terminal'**
  String get terminal;

  /// No description provided for @statusRuntimeError.
  ///
  /// In tr, this message translates to:
  /// **'Program bir hatayla durdu ya da 10 saniyede bitmedi. Ayrıntı terminalde.'**
  String get statusRuntimeError;

  /// No description provided for @statusRan.
  ///
  /// In tr, this message translates to:
  /// **'Program çalıştı.'**
  String get statusRan;

  /// No description provided for @statusNoteContains.
  ///
  /// In tr, this message translates to:
  /// **' Beklenen çıktı, yazdırdıklarının içinde bulundu.'**
  String get statusNoteContains;

  /// No description provided for @statusNoteCase.
  ///
  /// In tr, this message translates to:
  /// **' Büyük/küçük harf farkı önemsenmedi.'**
  String get statusNoteCase;

  /// No description provided for @statusPoints.
  ///
  /// In tr, this message translates to:
  /// **' +10 puan'**
  String get statusPoints;

  /// No description provided for @statusSolvedFull.
  ///
  /// In tr, this message translates to:
  /// **'Tebrikler! Problemi tamamladın!{points} 🎉{note}'**
  String statusSolvedFull(String points, String note);

  /// No description provided for @statusSolvedQuiet.
  ///
  /// In tr, this message translates to:
  /// **'Doğru! Problemi tamamladın.{points}{note}'**
  String statusSolvedQuiet(String points, String note);

  /// No description provided for @statusSolvedOff.
  ///
  /// In tr, this message translates to:
  /// **'Doğru.{points}{note}'**
  String statusSolvedOff(String points, String note);

  /// No description provided for @showDifference.
  ///
  /// In tr, this message translates to:
  /// **'Farkı göster'**
  String get showDifference;

  /// No description provided for @compareNoExpected.
  ///
  /// In tr, this message translates to:
  /// **'Bu kod için karşılaştırılacak bir beklenen çıktı yok.'**
  String get compareNoExpected;

  /// No description provided for @compareBeforeRun.
  ///
  /// In tr, this message translates to:
  /// **'Kodunu çalıştırdığında çıktın burada beklenen çıktıyla satır satır karşılaştırılır.'**
  String get compareBeforeRun;

  /// No description provided for @compareStopped.
  ///
  /// In tr, this message translates to:
  /// **'Program çıktı üretemeden durdu. Hata mesajı Terminal sekmesinde.'**
  String get compareStopped;

  /// No description provided for @compareMatches.
  ///
  /// In tr, this message translates to:
  /// **'Çıktın beklenen çıktıyla eşleşiyor.'**
  String get compareMatches;

  /// No description provided for @compareExpected.
  ///
  /// In tr, this message translates to:
  /// **'Beklenen'**
  String get compareExpected;

  /// No description provided for @compareYours.
  ///
  /// In tr, this message translates to:
  /// **'Senin çıktın'**
  String get compareYours;

  /// No description provided for @compareExtraLine.
  ///
  /// In tr, this message translates to:
  /// **'(fazla satır)'**
  String get compareExtraLine;

  /// No description provided for @compareMissingLine.
  ///
  /// In tr, this message translates to:
  /// **'(eksik satır)'**
  String get compareMissingLine;

  /// No description provided for @compareEmptyLine.
  ///
  /// In tr, this message translates to:
  /// **'(boş satır)'**
  String get compareEmptyLine;

  /// No description provided for @allOpenSolved.
  ///
  /// In tr, this message translates to:
  /// **'Açık olan tüm problemleri çözdün!'**
  String get allOpenSolved;

  /// No description provided for @allOpenSolvedBody.
  ///
  /// In tr, this message translates to:
  /// **'Yeni problemler, bir bölümün kolay ve orta problemlerini bitirdikçe açılır. Tüm listeye bakabilirsin.'**
  String get allOpenSolvedBody;

  /// No description provided for @nextStepBadge.
  ///
  /// In tr, this message translates to:
  /// **'SIRADAKİ ADIM'**
  String get nextStepBadge;

  /// No description provided for @continueAction.
  ///
  /// In tr, this message translates to:
  /// **'Devam et'**
  String get continueAction;

  /// No description provided for @start.
  ///
  /// In tr, this message translates to:
  /// **'Başla'**
  String get start;

  /// No description provided for @chapterProgressShort.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm ilerlemesi'**
  String get chapterProgressShort;

  /// No description provided for @chapterProgressLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm ilerlemesi: {done} / {total}'**
  String chapterProgressLabel(int done, int total);

  /// No description provided for @resumeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kaldığın yerden devam et'**
  String get resumeTitle;

  /// No description provided for @kodaShowUnread.
  ///
  /// In tr, this message translates to:
  /// **'Koda panelini göster, yeni mesaj var'**
  String get kodaShowUnread;

  /// No description provided for @kodaShow.
  ///
  /// In tr, this message translates to:
  /// **'Koda panelini göster'**
  String get kodaShow;

  /// No description provided for @timerPaused.
  ///
  /// In tr, this message translates to:
  /// **'Duraklatıldı · {minutes} dk'**
  String timerPaused(int minutes);

  /// No description provided for @timerFocus.
  ///
  /// In tr, this message translates to:
  /// **'Odak · {minutes} dk'**
  String timerFocus(int minutes);

  /// No description provided for @timerBreakTime.
  ///
  /// In tr, this message translates to:
  /// **'Mola zamanı'**
  String get timerBreakTime;

  /// No description provided for @timerBreak.
  ///
  /// In tr, this message translates to:
  /// **'Mola · {minutes} dk'**
  String timerBreak(int minutes);

  /// No description provided for @timerStart.
  ///
  /// In tr, this message translates to:
  /// **'Odak süresini başlat ({minutes} dk)'**
  String timerStart(int minutes);

  /// No description provided for @timerPause.
  ///
  /// In tr, this message translates to:
  /// **'Duraklat'**
  String get timerPause;

  /// No description provided for @timerStartBreak.
  ///
  /// In tr, this message translates to:
  /// **'Molaya başla ({minutes} dk)'**
  String timerStartBreak(int minutes);

  /// No description provided for @timerFinish.
  ///
  /// In tr, this message translates to:
  /// **'Bitir'**
  String get timerFinish;

  /// No description provided for @timerSkipBreak.
  ///
  /// In tr, this message translates to:
  /// **'Molayı atla'**
  String get timerSkipBreak;

  /// No description provided for @timerEndBreak.
  ///
  /// In tr, this message translates to:
  /// **'Molayı bitir'**
  String get timerEndBreak;

  /// No description provided for @breakOver.
  ///
  /// In tr, this message translates to:
  /// **'Mola bitti. Hazır olduğunda devam edebilirsin.'**
  String get breakOver;

  /// No description provided for @movementReminder.
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dakikadır çalışıyorsun. Kısa bir mola? Kalk, biraz hareket et.'**
  String movementReminder(int minutes);

  /// No description provided for @notNow.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi değil'**
  String get notNow;

  /// No description provided for @startBreak.
  ///
  /// In tr, this message translates to:
  /// **'Molaya başla'**
  String get startBreak;

  /// No description provided for @sessionRestored.
  ///
  /// In tr, this message translates to:
  /// **'Son oturumundaki kod geri yüklendi ({when}).'**
  String sessionRestored(String when);

  /// No description provided for @connectionErrorDetail.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı hatası: {error}'**
  String connectionErrorDetail(String error);

  /// No description provided for @hintFailed.
  ///
  /// In tr, this message translates to:
  /// **'İpucu alınamadı. Tekrar dene.'**
  String get hintFailed;

  /// No description provided for @codeEditorTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kod Editörü'**
  String get codeEditorTitle;

  /// No description provided for @percent.
  ///
  /// In tr, this message translates to:
  /// **'%{value}'**
  String percent(int value);

  /// No description provided for @hintTooltip.
  ///
  /// In tr, this message translates to:
  /// **'İpucu al ({key} + Shift + Enter)'**
  String hintTooltip(String key);

  /// No description provided for @nextHintButton.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki İpucu ({level}/{max})'**
  String nextHintButton(int level, int max);

  /// No description provided for @getHint.
  ///
  /// In tr, this message translates to:
  /// **'İpucu Al'**
  String get getHint;

  /// No description provided for @runTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Çalıştır ({key} + Enter)'**
  String runTooltip(String key);

  /// No description provided for @running.
  ///
  /// In tr, this message translates to:
  /// **'Çalışıyor…'**
  String get running;

  /// No description provided for @run.
  ///
  /// In tr, this message translates to:
  /// **'Çalıştır'**
  String get run;

  /// No description provided for @codeEditorLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kod editörü'**
  String get codeEditorLabel;

  /// No description provided for @codeEditorHint.
  ///
  /// In tr, this message translates to:
  /// **'Girinti için Tab, editörden çıkmak için Esc. Çalıştırmak için {key} + Enter.'**
  String codeEditorHint(String key);

  /// No description provided for @codeEditorPlaceholder.
  ///
  /// In tr, this message translates to:
  /// **'// C kodunu buraya yaz...'**
  String get codeEditorPlaceholder;

  /// No description provided for @tabTerminal.
  ///
  /// In tr, this message translates to:
  /// **'TERMINAL'**
  String get tabTerminal;

  /// No description provided for @tabCompare.
  ///
  /// In tr, this message translates to:
  /// **'KARŞILAŞTIRMA'**
  String get tabCompare;

  /// No description provided for @clear.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get clear;

  /// No description provided for @terminalIdle.
  ///
  /// In tr, this message translates to:
  /// **'Çalıştır butonuna bas...'**
  String get terminalIdle;

  /// No description provided for @kodaSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'C Programlama Eğitmeni'**
  String get kodaSubtitle;

  /// No description provided for @online.
  ///
  /// In tr, this message translates to:
  /// **'Çevrimiçi'**
  String get online;

  /// No description provided for @kodaHide.
  ///
  /// In tr, this message translates to:
  /// **'Koda panelini gizle'**
  String get kodaHide;

  /// No description provided for @kodaEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Kodu çalıştır veya\nbana bir şey sor!'**
  String get kodaEmpty;

  /// No description provided for @kodaThinking.
  ///
  /// In tr, this message translates to:
  /// **'Koda düşünüyor…'**
  String get kodaThinking;

  /// No description provided for @hintLevel.
  ///
  /// In tr, this message translates to:
  /// **'İpucu {level}/{max}'**
  String hintLevel(int level, int max);

  /// No description provided for @nextHint.
  ///
  /// In tr, this message translates to:
  /// **'Bir sonraki ipucu'**
  String get nextHint;

  /// No description provided for @kodaInputHint.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'ya bir şey sor…'**
  String get kodaInputHint;

  /// No description provided for @send.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get send;

  /// No description provided for @runningShort.
  ///
  /// In tr, this message translates to:
  /// **'Çalışıyor'**
  String get runningShort;

  /// No description provided for @breakDialogBody.
  ///
  /// In tr, this message translates to:
  /// **'{work} dakika odaklandın. {rest} dakika kalk, biraz hareket et, su iç. Kodun burada seni bekliyor.'**
  String breakDialogBody(int work, int rest);

  /// Printed by the starter code. ASCII only, same as problem 1 expected output.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba Dunya!'**
  String get starterGreeting;

  /// Spoken instead of a code block when reading aloud.
  ///
  /// In tr, this message translates to:
  /// **'kod örneği'**
  String get readAloudCodeExample;

  /// No description provided for @progressRingDone.
  ///
  /// In tr, this message translates to:
  /// **'tamam'**
  String get progressRingDone;

  /// No description provided for @lessonTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ders'**
  String get lessonTitle;

  /// No description provided for @lessonCardOf.
  ///
  /// In tr, this message translates to:
  /// **'{current} / {total}'**
  String lessonCardOf(int current, int total);

  /// No description provided for @lessonCardLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kart {current} / {total}'**
  String lessonCardLabel(int current, int total);

  /// No description provided for @lessonGoToCard.
  ///
  /// In tr, this message translates to:
  /// **'{number}. karta git'**
  String lessonGoToCard(int number);

  /// No description provided for @lessonPrev.
  ///
  /// In tr, this message translates to:
  /// **'Önceki'**
  String get lessonPrev;

  /// No description provided for @lessonNext.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki'**
  String get lessonNext;

  /// No description provided for @lessonFinish.
  ///
  /// In tr, this message translates to:
  /// **'Dersi bitir'**
  String get lessonFinish;

  /// No description provided for @lessonKeysHint.
  ///
  /// In tr, this message translates to:
  /// **'← → tuşlarıyla da kartlar arasında geçebilirsin.'**
  String get lessonKeysHint;

  /// No description provided for @lessonDoneTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ders tamamlandı!'**
  String get lessonDoneTitle;

  /// No description provided for @lessonDoneBody.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi öğrendiklerini bir problemde dene.'**
  String get lessonDoneBody;

  /// No description provided for @lessonPointsEarned.
  ///
  /// In tr, this message translates to:
  /// **'+{points} puan'**
  String lessonPointsEarned(int points);

  /// No description provided for @lessonAlreadyDone.
  ///
  /// In tr, this message translates to:
  /// **'Bu dersi daha önce bitirmiştin.'**
  String get lessonAlreadyDone;

  /// No description provided for @lessonRestart.
  ///
  /// In tr, this message translates to:
  /// **'Baştan başla'**
  String get lessonRestart;

  /// No description provided for @lessonToProblems.
  ///
  /// In tr, this message translates to:
  /// **'Problemlere geç'**
  String get lessonToProblems;

  /// No description provided for @lessonFinishedMark.
  ///
  /// In tr, this message translates to:
  /// **'Ders bitti'**
  String get lessonFinishedMark;

  /// No description provided for @lessonEditableCode.
  ///
  /// In tr, this message translates to:
  /// **'Düzenlenebilir kod. Çalıştırmak için {key} + Enter, kod alanından çıkmak için Esc.'**
  String lessonEditableCode(String key);

  /// No description provided for @lessonOutput.
  ///
  /// In tr, this message translates to:
  /// **'Çıktı'**
  String get lessonOutput;

  /// No description provided for @lessonNoOutput.
  ///
  /// In tr, this message translates to:
  /// **'(Program hiçbir şey yazdırmadı.)'**
  String get lessonNoOutput;

  /// No description provided for @lessonInputHint.
  ///
  /// In tr, this message translates to:
  /// **'Program girdi bekliyor: yaz ve Enter\'a bas'**
  String get lessonInputHint;

  /// No description provided for @lessonStop.
  ///
  /// In tr, this message translates to:
  /// **'Durdur'**
  String get lessonStop;

  /// No description provided for @lessonResetCode.
  ///
  /// In tr, this message translates to:
  /// **'Örneğe dön'**
  String get lessonResetCode;

  /// No description provided for @lessonEdited.
  ///
  /// In tr, this message translates to:
  /// **'düzenlendi'**
  String get lessonEdited;

  /// No description provided for @lessonChallengeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sıra sende'**
  String get lessonChallengeTitle;

  /// No description provided for @lessonChallengePass.
  ///
  /// In tr, this message translates to:
  /// **'Doğru! Çıktın beklenen çıktıyla aynı.'**
  String get lessonChallengePass;

  /// No description provided for @lessonCompileProblem.
  ///
  /// In tr, this message translates to:
  /// **'Kod henüz derlenmiyor. Derleyicinin mesajı aşağıda.'**
  String get lessonCompileProblem;

  /// No description provided for @lessonRunUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Kod şu an çalıştırılamadı. Bağlantını kontrol edip tekrar dene.'**
  String get lessonRunUnavailable;

  /// No description provided for @predictTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tahmin et'**
  String get predictTitle;

  /// No description provided for @predictPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Bu program ne yazdırır?'**
  String get predictPrompt;

  /// No description provided for @predictTypeHint.
  ///
  /// In tr, this message translates to:
  /// **'Tahminini yaz'**
  String get predictTypeHint;

  /// No description provided for @predictReveal.
  ///
  /// In tr, this message translates to:
  /// **'Çalıştır ve gör'**
  String get predictReveal;

  /// No description provided for @predictYourGuess.
  ///
  /// In tr, this message translates to:
  /// **'Tahminin'**
  String get predictYourGuess;

  /// No description provided for @predictActual.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek çıktı'**
  String get predictActual;

  /// No description provided for @predictRight.
  ///
  /// In tr, this message translates to:
  /// **'Tahminin doğru!'**
  String get predictRight;

  /// No description provided for @predictDifferent.
  ///
  /// In tr, this message translates to:
  /// **'Tahminin biraz farklıydı; sorun değil. İkisini yan yana karşılaştır.'**
  String get predictDifferent;

  /// No description provided for @quizTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kısa soru'**
  String get quizTitle;

  /// No description provided for @quizRight.
  ///
  /// In tr, this message translates to:
  /// **'Doğru!'**
  String get quizRight;

  /// No description provided for @quizNotQuite.
  ///
  /// In tr, this message translates to:
  /// **'Tam değil.'**
  String get quizNotQuite;

  /// No description provided for @quizOptionLabel.
  ///
  /// In tr, this message translates to:
  /// **'{option}. Seçenek {number}'**
  String quizOptionLabel(String option, int number);

  /// No description provided for @fillGapTitle.
  ///
  /// In tr, this message translates to:
  /// **'Boşluğu doldur'**
  String get fillGapTitle;

  /// No description provided for @fillGapBlank.
  ///
  /// In tr, this message translates to:
  /// **'{number}. boşluk'**
  String fillGapBlank(int number);

  /// No description provided for @fillGapAllRight.
  ///
  /// In tr, this message translates to:
  /// **'Hepsi doğru!'**
  String get fillGapAllRight;

  /// No description provided for @fillGapSomeRight.
  ///
  /// In tr, this message translates to:
  /// **'{right}/{total} boşluk doğru. İşaretli olana tekrar bak.'**
  String fillGapSomeRight(int right, int total);

  /// No description provided for @checkAnswer.
  ///
  /// In tr, this message translates to:
  /// **'Kontrol et'**
  String get checkAnswer;

  /// No description provided for @showAnswer.
  ///
  /// In tr, this message translates to:
  /// **'Cevabı göster'**
  String get showAnswer;

  /// No description provided for @lessonHint.
  ///
  /// In tr, this message translates to:
  /// **'İpucu'**
  String get lessonHint;

  /// No description provided for @lessonNextHint.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki ipucu'**
  String get lessonNextHint;

  /// No description provided for @spotBugTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hatayı bul'**
  String get spotBugTitle;

  /// No description provided for @spotBugPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Hatalı satıra dokun ya da ok tuşlarıyla seçip Enter\'a bas.'**
  String get spotBugPrompt;

  /// No description provided for @spotBugFound.
  ///
  /// In tr, this message translates to:
  /// **'Buldun!'**
  String get spotBugFound;

  /// No description provided for @spotBugNotThis.
  ///
  /// In tr, this message translates to:
  /// **'Bu satır doğru görünüyor. Başka bir satıra bak.'**
  String get spotBugNotThis;

  /// No description provided for @spotBugLineLabel.
  ///
  /// In tr, this message translates to:
  /// **'{number}. satır: {code}'**
  String spotBugLineLabel(int number, String code);

  /// No description provided for @lessonKodaExplain.
  ///
  /// In tr, this message translates to:
  /// **'Farklı anlat'**
  String get lessonKodaExplain;

  /// No description provided for @lessonKodaAsk.
  ///
  /// In tr, this message translates to:
  /// **'Bu örneği sor'**
  String get lessonKodaAsk;

  /// No description provided for @lessonKodaAskHint.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'ya bu kartla ilgili bir soru sor…'**
  String get lessonKodaAskHint;

  /// No description provided for @lessonKodaUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'ya şu an ulaşılamıyor. Biraz sonra tekrar dene.'**
  String get lessonKodaUnavailable;

  /// No description provided for @reflectTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kendi cümlenle'**
  String get reflectTitle;

  /// No description provided for @reflectHint.
  ///
  /// In tr, this message translates to:
  /// **'Bir iki cümleyle yaz…'**
  String get reflectHint;

  /// No description provided for @reflectSend.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'ya göster'**
  String get reflectSend;

  /// No description provided for @lessonKodaHide.
  ///
  /// In tr, this message translates to:
  /// **'Koda\'yı kapat'**
  String get lessonKodaHide;

  /// No description provided for @lessonPracticeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi pratik yap'**
  String get lessonPracticeTitle;

  /// No description provided for @lessonRefresher.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatma: {card}'**
  String lessonRefresher(String card);

  /// No description provided for @lessonRefresherHint.
  ///
  /// In tr, this message translates to:
  /// **'Bu problemin dayandığı ders kartını açar.'**
  String get lessonRefresherHint;

  /// No description provided for @lessonSimpler.
  ///
  /// In tr, this message translates to:
  /// **'Daha basit anlat'**
  String get lessonSimpler;

  /// No description provided for @glossaryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sözlük'**
  String get glossaryTitle;

  /// No description provided for @glossarySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'C\'de sık geçen kelimeler, kısa açıklamalarıyla.'**
  String get glossarySubtitle;

  /// No description provided for @glossarySearch.
  ///
  /// In tr, this message translates to:
  /// **'Terim ara…'**
  String get glossarySearch;

  /// No description provided for @glossaryNoMatch.
  ///
  /// In tr, this message translates to:
  /// **'Bu aramayla eşleşen terim yok.'**
  String get glossaryNoMatch;

  /// No description provided for @glossaryOpen.
  ///
  /// In tr, this message translates to:
  /// **'Sözlükte aç'**
  String get glossaryOpen;

  /// No description provided for @glossaryTermLabel.
  ///
  /// In tr, this message translates to:
  /// **'{term}, sözlük terimi'**
  String glossaryTermLabel(String term);

  /// No description provided for @glossaryCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} terim'**
  String glossaryCount(int count);

  /// No description provided for @pageGlossaryHint.
  ///
  /// In tr, this message translates to:
  /// **'Kelimeler ve kısa açıklamaları'**
  String get pageGlossaryHint;

  /// No description provided for @traceTitle.
  ///
  /// In tr, this message translates to:
  /// **'Adım adım izle'**
  String get traceTitle;

  /// No description provided for @traceStepOf.
  ///
  /// In tr, this message translates to:
  /// **'Adım {step} / {total}'**
  String traceStepOf(int step, int total);

  /// No description provided for @traceStepLabel.
  ///
  /// In tr, this message translates to:
  /// **'Adım {step} / {total}: {line}. satır çalıştı.'**
  String traceStepLabel(int step, int total, int line);

  /// No description provided for @traceNext.
  ///
  /// In tr, this message translates to:
  /// **'İleri'**
  String get traceNext;

  /// No description provided for @traceBack.
  ///
  /// In tr, this message translates to:
  /// **'Geri'**
  String get traceBack;

  /// No description provided for @traceRestart.
  ///
  /// In tr, this message translates to:
  /// **'Başa dön'**
  String get traceRestart;

  /// No description provided for @tracePlay.
  ///
  /// In tr, this message translates to:
  /// **'Oynat'**
  String get tracePlay;

  /// No description provided for @tracePause.
  ///
  /// In tr, this message translates to:
  /// **'Duraklat'**
  String get tracePause;

  /// No description provided for @traceVariables.
  ///
  /// In tr, this message translates to:
  /// **'Değişkenler'**
  String get traceVariables;

  /// No description provided for @traceNoVars.
  ///
  /// In tr, this message translates to:
  /// **'Henüz değişken yok.'**
  String get traceNoVars;

  /// No description provided for @traceChanged.
  ///
  /// In tr, this message translates to:
  /// **'değişti'**
  String get traceChanged;

  /// No description provided for @traceJump.
  ///
  /// In tr, this message translates to:
  /// **'Adıma git'**
  String get traceJump;

  /// No description provided for @traceIntro.
  ///
  /// In tr, this message translates to:
  /// **'İleri\'ye bas: her adımda bir satır çalışır, değişkenler ve çıktı güncellenir.'**
  String get traceIntro;

  /// No description provided for @memTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bellek'**
  String get memTitle;

  /// No description provided for @memStack.
  ///
  /// In tr, this message translates to:
  /// **'Stack (yerel değişkenler)'**
  String get memStack;

  /// No description provided for @memHeap.
  ///
  /// In tr, this message translates to:
  /// **'Heap (malloc ile ayrılan)'**
  String get memHeap;

  /// No description provided for @memFreed.
  ///
  /// In tr, this message translates to:
  /// **'serbest bırakıldı'**
  String get memFreed;

  /// No description provided for @memBytes.
  ///
  /// In tr, this message translates to:
  /// **'{n} bayt'**
  String memBytes(int n);

  /// No description provided for @memPointsTo.
  ///
  /// In tr, this message translates to:
  /// **'{name} şunu gösteriyor: {target}'**
  String memPointsTo(String name, String target);

  /// No description provided for @memPointsNull.
  ///
  /// In tr, this message translates to:
  /// **'{name} hiçbir yeri göstermiyor (NULL)'**
  String memPointsNull(String name);

  /// No description provided for @memDangling.
  ///
  /// In tr, this message translates to:
  /// **'serbest bırakılmış bir bloğu gösteriyor'**
  String get memDangling;

  /// No description provided for @memAddress.
  ///
  /// In tr, this message translates to:
  /// **'adres {addr}'**
  String memAddress(String addr);

  /// No description provided for @memEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bellekte bir şey yok.'**
  String get memEmpty;

  /// No description provided for @memShortAddresses.
  ///
  /// In tr, this message translates to:
  /// **'Adresler kısaltıldı; gerçek adresler daha uzundur.'**
  String get memShortAddresses;

  /// No description provided for @lessonLeftTitle.
  ///
  /// In tr, this message translates to:
  /// **'Neredeyse bitti!'**
  String get lessonLeftTitle;

  /// No description provided for @lessonLeftBody.
  ///
  /// In tr, this message translates to:
  /// **'Dersi bitirmek için bu alıştırmaları birer kez dene. Doğru olmaları gerekmiyor.'**
  String get lessonLeftBody;

  /// No description provided for @lessonLeftItem.
  ///
  /// In tr, this message translates to:
  /// **'{card}. {title}: {task}'**
  String lessonLeftItem(int card, String title, String task);

  /// No description provided for @lessonTaskRun.
  ///
  /// In tr, this message translates to:
  /// **'Örneği çalıştır'**
  String get lessonTaskRun;

  /// No description provided for @lessonTaskChallenge.
  ///
  /// In tr, this message translates to:
  /// **'Görevi dene'**
  String get lessonTaskChallenge;

  /// No description provided for @lessonTaskPredict.
  ///
  /// In tr, this message translates to:
  /// **'Tahminini kontrol et'**
  String get lessonTaskPredict;

  /// No description provided for @lessonTaskQuiz.
  ///
  /// In tr, this message translates to:
  /// **'Soruyu cevapla'**
  String get lessonTaskQuiz;

  /// No description provided for @lessonTaskFillGap.
  ///
  /// In tr, this message translates to:
  /// **'Boşlukları doldur'**
  String get lessonTaskFillGap;

  /// No description provided for @lessonTaskSpotBug.
  ///
  /// In tr, this message translates to:
  /// **'Hatayı bul'**
  String get lessonTaskSpotBug;

  /// No description provided for @lessonTaskTrace.
  ///
  /// In tr, this message translates to:
  /// **'Adım adım izle, sonuna kadar'**
  String get lessonTaskTrace;

  /// No description provided for @pgPrintfTitle.
  ///
  /// In tr, this message translates to:
  /// **'printf tezgâhı'**
  String get pgPrintfTitle;

  /// No description provided for @pgFormat.
  ///
  /// In tr, this message translates to:
  /// **'Biçim'**
  String get pgFormat;

  /// No description provided for @pgValue.
  ///
  /// In tr, this message translates to:
  /// **'Değer'**
  String get pgValue;

  /// No description provided for @pgSpaces.
  ///
  /// In tr, this message translates to:
  /// **'· bir boşluk demek; köşeli parantezler çıktının başını ve sonunu gösterir.'**
  String get pgSpaces;

  /// No description provided for @pgRealRun.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek çalıştırmayla kontrol et'**
  String get pgRealRun;

  /// No description provided for @pgRealSame.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek program da aynısını yazdı.'**
  String get pgRealSame;

  /// No description provided for @pgRealDiff.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek program farklı yazdı: {out}'**
  String pgRealDiff(String out);

  /// No description provided for @pgRealUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Şu an kod çalıştırılamıyor; uygulamanın sonucu yine de doğru olmalı.'**
  String get pgRealUnavailable;

  /// No description provided for @pgNeedInt.
  ///
  /// In tr, this message translates to:
  /// **'Bir tam sayı yaz (örneğin 42).'**
  String get pgNeedInt;

  /// No description provided for @pgNeedReal.
  ///
  /// In tr, this message translates to:
  /// **'Bir sayı yaz (örneğin 3.14).'**
  String get pgNeedReal;

  /// No description provided for @pgNeedChar.
  ///
  /// In tr, this message translates to:
  /// **'Bir karakter yaz.'**
  String get pgNeedChar;

  /// No description provided for @pgPartWidth.
  ///
  /// In tr, this message translates to:
  /// **'en az {n} karakter'**
  String pgPartWidth(int n);

  /// No description provided for @pgPartLeft.
  ///
  /// In tr, this message translates to:
  /// **'sola yaslı'**
  String get pgPartLeft;

  /// No description provided for @pgPartRight.
  ///
  /// In tr, this message translates to:
  /// **'sağa yaslı'**
  String get pgPartRight;

  /// No description provided for @pgPartZero.
  ///
  /// In tr, this message translates to:
  /// **'boşluklar yerine 0'**
  String get pgPartZero;

  /// No description provided for @pgPartPlus.
  ///
  /// In tr, this message translates to:
  /// **'işaret her zaman yazılır'**
  String get pgPartPlus;

  /// No description provided for @pgPartDecimals.
  ///
  /// In tr, this message translates to:
  /// **'noktadan sonra {n} basamak'**
  String pgPartDecimals(int n);

  /// No description provided for @pgPartMaxChars.
  ///
  /// In tr, this message translates to:
  /// **'en fazla {n} karakter'**
  String pgPartMaxChars(int n);

  /// No description provided for @pgPartHex.
  ///
  /// In tr, this message translates to:
  /// **'16\'lık tabanda'**
  String get pgPartHex;

  /// No description provided for @pgPartOctal.
  ///
  /// In tr, this message translates to:
  /// **'8\'lik tabanda'**
  String get pgPartOctal;

  /// No description provided for @pgPartExp.
  ///
  /// In tr, this message translates to:
  /// **'üslü gösterim'**
  String get pgPartExp;

  /// No description provided for @pgPartPercent.
  ///
  /// In tr, this message translates to:
  /// **'% işaretinin kendisi'**
  String get pgPartPercent;

  /// No description provided for @pgLoopTitle.
  ///
  /// In tr, this message translates to:
  /// **'Döngü kaydırıcıları'**
  String get pgLoopTitle;

  /// No description provided for @pgStart.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç'**
  String get pgStart;

  /// No description provided for @pgEnd.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş'**
  String get pgEnd;

  /// No description provided for @pgStep.
  ///
  /// In tr, this message translates to:
  /// **'Adım'**
  String get pgStep;

  /// No description provided for @pgCondition.
  ///
  /// In tr, this message translates to:
  /// **'Koşul'**
  String get pgCondition;

  /// No description provided for @pgLoopRuns.
  ///
  /// In tr, this message translates to:
  /// **'{n} tur'**
  String pgLoopRuns(int n);

  /// No description provided for @pgLoopNever.
  ///
  /// In tr, this message translates to:
  /// **'Koşul en baştan yanlış: döngü hiç çalışmaz.'**
  String get pgLoopNever;

  /// No description provided for @pgLoopAfter.
  ///
  /// In tr, this message translates to:
  /// **'Döngüden sonra {name} = {value}'**
  String pgLoopAfter(String name, int value);

  /// No description provided for @pgLoopTooLong.
  ///
  /// In tr, this message translates to:
  /// **'50 turdan sonra durdurduk: bu döngü çok uzun ya da hiç bitmiyor.'**
  String get pgLoopTooLong;

  /// No description provided for @pgDecrease.
  ///
  /// In tr, this message translates to:
  /// **'{label} azalt'**
  String pgDecrease(String label);

  /// No description provided for @pgIncrease.
  ///
  /// In tr, this message translates to:
  /// **'{label} artır'**
  String pgIncrease(String label);

  /// No description provided for @pgIfTitle.
  ///
  /// In tr, this message translates to:
  /// **'if / else akışı'**
  String get pgIfTitle;

  /// No description provided for @pgYes.
  ///
  /// In tr, this message translates to:
  /// **'evet'**
  String get pgYes;

  /// No description provided for @pgNo.
  ///
  /// In tr, this message translates to:
  /// **'hayır'**
  String get pgNo;

  /// No description provided for @pgIfValue.
  ///
  /// In tr, this message translates to:
  /// **'{name} değeri'**
  String pgIfValue(String name);

  /// No description provided for @pgIfPrints.
  ///
  /// In tr, this message translates to:
  /// **'{name} = {value} olduğunda program {result} yazar.'**
  String pgIfPrints(String name, int value, String result);

  /// No description provided for @pgPrecTitle.
  ///
  /// In tr, this message translates to:
  /// **'Öncelik adım adım'**
  String get pgPrecTitle;

  /// No description provided for @pgPrecOwn.
  ///
  /// In tr, this message translates to:
  /// **'Kendi ifadeni yaz'**
  String get pgPrecOwn;

  /// No description provided for @pgPrecInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu ifadeyi okuyamadım. Sayılar, + - * / %, < > <= >= == != ve parantez kullanabilirsin.'**
  String get pgPrecInvalid;

  /// No description provided for @pgPrecDivZero.
  ///
  /// In tr, this message translates to:
  /// **'Sıfıra bölme: C\'de bu bir hata.'**
  String get pgPrecDivZero;

  /// No description provided for @pgPrecDone.
  ///
  /// In tr, this message translates to:
  /// **'Sonuç: {value}'**
  String pgPrecDone(int value);

  /// No description provided for @pgPrecTree.
  ///
  /// In tr, this message translates to:
  /// **'İfade ağacı'**
  String get pgPrecTree;

  /// No description provided for @pgWhyParens.
  ///
  /// In tr, this message translates to:
  /// **'Parantez içi önce hesaplanır.'**
  String get pgWhyParens;

  /// No description provided for @pgWhyUnary.
  ///
  /// In tr, this message translates to:
  /// **'Önce eksi işareti uygulanır.'**
  String get pgWhyUnary;

  /// No description provided for @pgWhyMultiply.
  ///
  /// In tr, this message translates to:
  /// **'* / % işlemleri + ve - işlemlerinden önce yapılır.'**
  String get pgWhyMultiply;

  /// No description provided for @pgWhyAdd.
  ///
  /// In tr, this message translates to:
  /// **'+ ve - işlemleri karşılaştırmalardan önce yapılır.'**
  String get pgWhyAdd;

  /// No description provided for @pgWhyCompare.
  ///
  /// In tr, this message translates to:
  /// **'< > <= >= karşılaştırmaları == ve != işlemlerinden önce yapılır.'**
  String get pgWhyCompare;

  /// No description provided for @pgWhyLeft.
  ///
  /// In tr, this message translates to:
  /// **'Aynı seviyedeki işlemler soldan sağa yapılır.'**
  String get pgWhyLeft;

  /// No description provided for @pgStructTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapı düzeni'**
  String get pgStructTitle;

  /// No description provided for @pgStructHint.
  ///
  /// In tr, this message translates to:
  /// **'Alanların sırasını değiştir: boşluk nasıl değişiyor?'**
  String get pgStructHint;

  /// No description provided for @pgStructSize.
  ///
  /// In tr, this message translates to:
  /// **'sizeof(struct {name}) = {size} bayt'**
  String pgStructSize(String name, int size);

  /// No description provided for @pgStructPadding.
  ///
  /// In tr, this message translates to:
  /// **'{n} bayt boşluk (padding)'**
  String pgStructPadding(int n);

  /// No description provided for @pgStructPaddingLabel.
  ///
  /// In tr, this message translates to:
  /// **'boşluk'**
  String get pgStructPaddingLabel;

  /// No description provided for @pgStructReal.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek derleyici de aynı düzeni verdi: sizeof = {size}.'**
  String pgStructReal(int size);

  /// No description provided for @pgStructRealDiff.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek derleyici farklı bir düzen verdi.'**
  String get pgStructRealDiff;

  /// No description provided for @pgMoveUp.
  ///
  /// In tr, this message translates to:
  /// **'{name} alanını yukarı taşı'**
  String pgMoveUp(String name);

  /// No description provided for @pgMoveDown.
  ///
  /// In tr, this message translates to:
  /// **'{name} alanını aşağı taşı'**
  String pgMoveDown(String name);

  /// No description provided for @pgStructByte.
  ///
  /// In tr, this message translates to:
  /// **'bayt {offset}: {owner}'**
  String pgStructByte(int offset, String owner);

  /// No description provided for @traceFiles.
  ///
  /// In tr, this message translates to:
  /// **'Dosyalar'**
  String get traceFiles;

  /// No description provided for @traceFileEmpty.
  ///
  /// In tr, this message translates to:
  /// **'(boş)'**
  String get traceFileEmpty;

  /// No description provided for @parsonsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Satırları sırala'**
  String get parsonsTitle;

  /// No description provided for @parsonsIntro.
  ///
  /// In tr, this message translates to:
  /// **'Satırları sürükleyerek ya da oklarla doğru sıraya koy.'**
  String get parsonsIntro;

  /// No description provided for @parsonsIntroAside.
  ///
  /// In tr, this message translates to:
  /// **'Programa ait olmayan satırları kenara koy.'**
  String get parsonsIntroAside;

  /// No description provided for @parsonsIntroIndent.
  ///
  /// In tr, this message translates to:
  /// **'İç içe bloklar için girintiyi de ayarla.'**
  String get parsonsIntroIndent;

  /// No description provided for @parsonsKeys.
  ///
  /// In tr, this message translates to:
  /// **'Klavye: Boşluk ile bir satırı al, ↑ ↓ ile taşı, tekrar Boşluk ile bırak.'**
  String get parsonsKeys;

  /// No description provided for @parsonsAside.
  ///
  /// In tr, this message translates to:
  /// **'Kenara konanlar'**
  String get parsonsAside;

  /// No description provided for @parsonsCheck.
  ///
  /// In tr, this message translates to:
  /// **'Sırayı kontrol et'**
  String get parsonsCheck;

  /// No description provided for @parsonsRight.
  ///
  /// In tr, this message translates to:
  /// **'Doğru sıra! İstersen çalıştırıp çıktısına bak.'**
  String get parsonsRight;

  /// No description provided for @parsonsMissing.
  ///
  /// In tr, this message translates to:
  /// **'Bir satır eksik: kenara koyduklarına bak.'**
  String get parsonsMissing;

  /// No description provided for @parsonsExtra.
  ///
  /// In tr, this message translates to:
  /// **'{line} bu programa ait değil.'**
  String parsonsExtra(String line);

  /// No description provided for @parsonsBefore.
  ///
  /// In tr, this message translates to:
  /// **'{a} satırı, {b} satırından önce gelmeli.'**
  String parsonsBefore(String a, String b);

  /// No description provided for @parsonsIndentWrong.
  ///
  /// In tr, this message translates to:
  /// **'{line} satırının girintisi yanlış.'**
  String parsonsIndentWrong(String line);

  /// No description provided for @parsonsUp.
  ///
  /// In tr, this message translates to:
  /// **'Yukarı taşı'**
  String get parsonsUp;

  /// No description provided for @parsonsDown.
  ///
  /// In tr, this message translates to:
  /// **'Aşağı taşı'**
  String get parsonsDown;

  /// No description provided for @parsonsIndentIn.
  ///
  /// In tr, this message translates to:
  /// **'İçeri al'**
  String get parsonsIndentIn;

  /// No description provided for @parsonsIndentOut.
  ///
  /// In tr, this message translates to:
  /// **'Dışarı al'**
  String get parsonsIndentOut;

  /// No description provided for @parsonsSetAside.
  ///
  /// In tr, this message translates to:
  /// **'Kenara koy'**
  String get parsonsSetAside;

  /// No description provided for @parsonsPutBack.
  ///
  /// In tr, this message translates to:
  /// **'Programa geri ekle'**
  String get parsonsPutBack;

  /// No description provided for @parsonsRow.
  ///
  /// In tr, this message translates to:
  /// **'{n}. satır: {line}'**
  String parsonsRow(int n, String line);

  /// No description provided for @parsonsRowIndent.
  ///
  /// In tr, this message translates to:
  /// **'girinti {n}'**
  String parsonsRowIndent(int n);

  /// No description provided for @parsonsPicked.
  ///
  /// In tr, this message translates to:
  /// **'alındı, oklarla taşı'**
  String get parsonsPicked;

  /// No description provided for @lessonTaskParsons.
  ///
  /// In tr, this message translates to:
  /// **'Satırları sırala'**
  String get lessonTaskParsons;

  /// No description provided for @parsonsKeysIndent.
  ///
  /// In tr, this message translates to:
  /// **'← → girintiyi değiştirir.'**
  String get parsonsKeysIndent;

  /// No description provided for @reviewTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar'**
  String get reviewTitle;

  /// No description provided for @reviewSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Bitirdiğin derslerden birkaç kısa soru. Atlamak her zaman serbest.'**
  String get reviewSubtitle;

  /// No description provided for @reviewReady.
  ///
  /// In tr, this message translates to:
  /// **'{n} kart tekrar için hazır'**
  String reviewReady(int n);

  /// No description provided for @reviewStart.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar et'**
  String get reviewStart;

  /// No description provided for @reviewFrom.
  ///
  /// In tr, this message translates to:
  /// **'{topic} · {card}'**
  String reviewFrom(String topic, String card);

  /// No description provided for @reviewSkip.
  ///
  /// In tr, this message translates to:
  /// **'Atla'**
  String get reviewSkip;

  /// No description provided for @reviewDone.
  ///
  /// In tr, this message translates to:
  /// **'Bugünlük bu kadar. Bu kartlar birkaç gün sonra yeniden gelecek.'**
  String get reviewDone;

  /// No description provided for @reviewNothing.
  ///
  /// In tr, this message translates to:
  /// **'Şu an tekrar edilecek kart yok. Bir dersi bitirdiğinde soruları burada yeniden görürsün.'**
  String get reviewNothing;

  /// No description provided for @setReviewDeck.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar kartları'**
  String get setReviewDeck;

  /// No description provided for @setReviewDeckDesc.
  ///
  /// In tr, this message translates to:
  /// **'Bitirdiğin derslerden soruları birkaç gün sonra panoda yeniden göster.'**
  String get setReviewDeckDesc;

  /// No description provided for @errorHelpTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ne olmuş olabilir?'**
  String get errorHelpTitle;

  /// No description provided for @errorHelpWarningTitle.
  ///
  /// In tr, this message translates to:
  /// **'Program çalıştı, ama derleyici bir şey fark etti'**
  String get errorHelpWarningTitle;

  /// No description provided for @errorHelpLine.
  ///
  /// In tr, this message translates to:
  /// **'Satır {line}'**
  String errorHelpLine(int line);

  /// No description provided for @errorHelpOpenCard.
  ///
  /// In tr, this message translates to:
  /// **'Konuyu aç: {title}'**
  String errorHelpOpenCard(String title);

  /// No description provided for @errorHelpRawWarnings.
  ///
  /// In tr, this message translates to:
  /// **'Derleyici uyarıları'**
  String get errorHelpRawWarnings;

  /// No description provided for @mistakesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hata defteri'**
  String get mistakesTitle;

  /// No description provided for @mistakesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Zorlandığın yerler burada toplanır; konuyu açıp yeniden bakabilirsin. Bu defteri yalnızca sen görürsün.'**
  String get mistakesSubtitle;

  /// No description provided for @mistakesCodeSection.
  ///
  /// In tr, this message translates to:
  /// **'Kodunda karşılaştıkların'**
  String get mistakesCodeSection;

  /// No description provided for @mistakesQuestionsSection.
  ///
  /// In tr, this message translates to:
  /// **'Zorlandığın sorular'**
  String get mistakesQuestionsSection;

  /// No description provided for @mistakesEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Defterin şimdilik boş. Bir soruda zorlandığında ya da kodun derlenmediğinde burada not alınır.'**
  String get mistakesEmpty;

  /// No description provided for @mistakesOff.
  ///
  /// In tr, this message translates to:
  /// **'Hata defteri kapalı, yeni bir şey not edilmiyor. Ayarlar\'daki \"Hata defteri\" ile açabilirsin.'**
  String get mistakesOff;

  /// No description provided for @mistakesGotIt.
  ///
  /// In tr, this message translates to:
  /// **'Anladım'**
  String get mistakesGotIt;

  /// No description provided for @mistakesClear.
  ///
  /// In tr, this message translates to:
  /// **'Defteri temizle'**
  String get mistakesClear;

  /// No description provided for @mistakesClearConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Defterdeki her şey silinsin mi? Bu geri alınamaz.'**
  String get mistakesClearConfirm;

  /// No description provided for @mistakesClearYes.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get mistakesClearYes;

  /// No description provided for @mistakesInDeck.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar kartlarında'**
  String get mistakesInDeck;

  /// No description provided for @mistakesSeen.
  ///
  /// In tr, this message translates to:
  /// **'Son: {date}'**
  String mistakesSeen(String date);

  /// No description provided for @mistakesTypeQuiz.
  ///
  /// In tr, this message translates to:
  /// **'Soru'**
  String get mistakesTypeQuiz;

  /// No description provided for @mistakesTypePredict.
  ///
  /// In tr, this message translates to:
  /// **'Tahmin'**
  String get mistakesTypePredict;

  /// No description provided for @mistakesTypeFillGap.
  ///
  /// In tr, this message translates to:
  /// **'Boşluk doldurma'**
  String get mistakesTypeFillGap;

  /// No description provided for @mistakesTypeSpotBug.
  ///
  /// In tr, this message translates to:
  /// **'Hatayı bul'**
  String get mistakesTypeSpotBug;

  /// No description provided for @mistakesTypeChallenge.
  ///
  /// In tr, this message translates to:
  /// **'Kendin dene'**
  String get mistakesTypeChallenge;

  /// No description provided for @mistakesLink.
  ///
  /// In tr, this message translates to:
  /// **'Hata defterim'**
  String get mistakesLink;

  /// No description provided for @setMistakeNotebook.
  ///
  /// In tr, this message translates to:
  /// **'Hata defteri'**
  String get setMistakeNotebook;

  /// No description provided for @setMistakeNotebookDesc.
  ///
  /// In tr, this message translates to:
  /// **'Yanlış ilk cevaplarını, zorlandığın görevleri ve kodundaki derleyici hatalarını yalnızca senin görebileceğin bir deftere not et. Sık karşılaşılanlar tekrar kartlarına eklenir.'**
  String get setMistakeNotebookDesc;

  /// No description provided for @insightsAskTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dersleri birlikte iyileştirelim mi?'**
  String get insightsAskTitle;

  /// No description provided for @insightsAskBody.
  ///
  /// In tr, this message translates to:
  /// **'Hangi kartların kafa karıştırdığını bulmak için, kartlarda ne olduğunu isimsiz olarak sayabilir miyiz? Sadece sayılar gider: bir kartın kaç kez açıldığı, ilk cevabın doğru mu yanlış mı olduğu, atlandığı, \"Farklı anlat\" ya da ipucu istendiği ve kartta yaklaşık ne kadar kalındığı.'**
  String get insightsAskBody;

  /// No description provided for @insightsAskWhat.
  ///
  /// In tr, this message translates to:
  /// **'Adın, e-postan, cevapların, kodun ve kim olduğun gönderilmez. Kararını Ayarlar\'da her zaman değiştirebilirsin.'**
  String get insightsAskWhat;

  /// No description provided for @insightsAskYes.
  ///
  /// In tr, this message translates to:
  /// **'Evet, paylaş'**
  String get insightsAskYes;

  /// No description provided for @insightsAskNo.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşma'**
  String get insightsAskNo;

  /// No description provided for @setShareInsights.
  ///
  /// In tr, this message translates to:
  /// **'Ders kartları için isimsiz sayılar'**
  String get setShareInsights;

  /// No description provided for @setShareInsightsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kartların ne kadar açıldığını, ilk cevabın doğru mu yanlış mı olduğunu ve atlanıp atlanmadığını isimsiz olarak say. Kim olduğun, cevapların ya da kodun gönderilmez.'**
  String get setShareInsightsDesc;

  /// No description provided for @insightsChoiceYes.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get insightsChoiceYes;

  /// No description provided for @insightsChoiceNo.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşma'**
  String get insightsChoiceNo;

  /// No description provided for @insightsChoiceAsk.
  ///
  /// In tr, this message translates to:
  /// **'Sonra sor'**
  String get insightsChoiceAsk;

  /// No description provided for @privacyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Aydınlatma metni'**
  String get privacyTitle;

  /// No description provided for @privacyUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Son güncelleme: {date}'**
  String privacyUpdated(String date);

  /// No description provided for @privacyRead.
  ///
  /// In tr, this message translates to:
  /// **'Aydınlatma metnini oku'**
  String get privacyRead;

  /// No description provided for @privacyBeforeSignUp.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt olmadan önce: verilerin nasıl işlenir?'**
  String get privacyBeforeSignUp;

  /// No description provided for @practiceOneMore.
  ///
  /// In tr, this message translates to:
  /// **'Bir tane daha'**
  String get practiceOneMore;

  /// No description provided for @practiceVariant.
  ///
  /// In tr, this message translates to:
  /// **'Benzer bir alıştırma · {n}/{total}'**
  String practiceVariant(int n, int total);

  /// No description provided for @runTimeout.
  ///
  /// In tr, this message translates to:
  /// **'Zaman aşımı (10s)'**
  String get runTimeout;

  /// No description provided for @runOutputTooLong.
  ///
  /// In tr, this message translates to:
  /// **'Çıktı çok uzun (1 MB sınırı)'**
  String get runOutputTooLong;

  /// No description provided for @traceCantCompile.
  ///
  /// In tr, this message translates to:
  /// **'Kod derlenmiyor, bu yüzden adım adım izlenemiyor. Önce Çalıştır\'a bas ve hatayı bul.'**
  String get traceCantCompile;

  /// No description provided for @traceNotSupported.
  ///
  /// In tr, this message translates to:
  /// **'Adım adım izleme {line}. satırdaki `{what}` kısmını henüz desteklemiyor. Programı Çalıştır ile yine çalıştırabilirsin.'**
  String traceNotSupported(String what, int line);

  /// No description provided for @traceStopped.
  ///
  /// In tr, this message translates to:
  /// **'Program burada durdu: {why}'**
  String traceStopped(String why);

  /// No description provided for @traceWhyUninitialized.
  ///
  /// In tr, this message translates to:
  /// **'`{name}` henüz bir değer almadan kullanıldı.'**
  String traceWhyUninitialized(String name);

  /// No description provided for @traceWhyOutOfBounds.
  ///
  /// In tr, this message translates to:
  /// **'`{name}` dizisinin dışına çıkıldı.'**
  String traceWhyOutOfBounds(String name);

  /// No description provided for @traceWhyAfterFree.
  ///
  /// In tr, this message translates to:
  /// **'`free` ile geri verilmiş bellek kullanıldı.'**
  String get traceWhyAfterFree;

  /// No description provided for @traceWhyGone.
  ///
  /// In tr, this message translates to:
  /// **'`{name}` artık yok: ait olduğu blok ya da fonksiyon bitti.'**
  String traceWhyGone(String name);

  /// No description provided for @traceWhyNull.
  ///
  /// In tr, this message translates to:
  /// **'NULL bir işaretçi kullanıldı; hiçbir yeri göstermiyor.'**
  String get traceWhyNull;

  /// No description provided for @traceWhyDivZero.
  ///
  /// In tr, this message translates to:
  /// **'Sıfıra bölme.'**
  String get traceWhyDivZero;

  /// No description provided for @traceWhyTooDeep.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla iç içe fonksiyon çağrısı var; özyineleme hiç durmuyor olabilir.'**
  String get traceWhyTooDeep;

  /// No description provided for @traceWhyNoReturn.
  ///
  /// In tr, this message translates to:
  /// **'`{name}` bir değer döndürmeden bitti.'**
  String traceWhyNoReturn(String name);

  /// No description provided for @traceWhyNoTerminator.
  ///
  /// In tr, this message translates to:
  /// **'`{name}` içindeki metnin sonunda `\\0` yok.'**
  String traceWhyNoTerminator(String name);

  /// No description provided for @traceWhyOther.
  ///
  /// In tr, this message translates to:
  /// **'C\'nin izin vermediği bir şey oldu ({detail}).'**
  String traceWhyOther(String detail);

  /// No description provided for @traceStepLimit.
  ///
  /// In tr, this message translates to:
  /// **'İzleme çok uzun sürdü ve burada durdu; program bitmeyen bir döngüde olabilir.'**
  String get traceStepLimit;

  /// No description provided for @traceNeedsInput.
  ///
  /// In tr, this message translates to:
  /// **'Program klavyeden daha fazla girdi istedi. İzleme, son çalıştırmada terminale yazdıklarını kullanır: önce Çalıştır\'a bas ve girdileri yaz.'**
  String get traceNeedsInput;

  /// No description provided for @traceNothing.
  ///
  /// In tr, this message translates to:
  /// **'Bu programda izlenecek bir adım yok.'**
  String get traceNothing;

  /// No description provided for @traceUsesInput.
  ///
  /// In tr, this message translates to:
  /// **'Girdi olarak son çalıştırmada yazdıkların kullanılıyor: {input}'**
  String traceUsesInput(String input);

  /// No description provided for @classesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sınıflar'**
  String get classesTitle;

  /// No description provided for @classesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Öğretmeninin verdiği kodla bir sınıfa katıl ve ödevlerini burada gör.'**
  String get classesSubtitle;

  /// No description provided for @classesLink.
  ///
  /// In tr, this message translates to:
  /// **'Sınıflarım'**
  String get classesLink;

  /// No description provided for @classesJoinTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sınıfa katıl'**
  String get classesJoinTitle;

  /// No description provided for @classesJoinHint.
  ///
  /// In tr, this message translates to:
  /// **'Sınıf kodu (ör. K7M2QX)'**
  String get classesJoinHint;

  /// No description provided for @classesJoin.
  ///
  /// In tr, this message translates to:
  /// **'Katıl'**
  String get classesJoin;

  /// No description provided for @classesJoinedNow.
  ///
  /// In tr, this message translates to:
  /// **'Sınıfa katıldın: {name}'**
  String classesJoinedNow(String name);

  /// No description provided for @classesNone.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bir sınıfta değilsin. Öğretmenin sana bir kod verdiyse yukarıya yaz.'**
  String get classesNone;

  /// No description provided for @classesTeacher.
  ///
  /// In tr, this message translates to:
  /// **'Öğretmen: {name}'**
  String classesTeacher(String name);

  /// No description provided for @classesAssignments.
  ///
  /// In tr, this message translates to:
  /// **'Ödevler'**
  String get classesAssignments;

  /// No description provided for @classesNoAssignments.
  ///
  /// In tr, this message translates to:
  /// **'Henüz ödev yok.'**
  String get classesNoAssignments;

  /// No description provided for @classesDone.
  ///
  /// In tr, this message translates to:
  /// **'Bitti'**
  String get classesDone;

  /// No description provided for @classesLeave.
  ///
  /// In tr, this message translates to:
  /// **'Sınıftan ayrıl'**
  String get classesLeave;

  /// No description provided for @classesLeaveConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Bu sınıftan ayrılmak istiyor musun? ({name}) Öğretmenin artık ilerlemeni göremez.'**
  String classesLeaveConfirm(String name);

  /// No description provided for @classesLeaveYes.
  ///
  /// In tr, this message translates to:
  /// **'Ayrıl'**
  String get classesLeaveYes;

  /// No description provided for @classesWhatTeacherSees.
  ///
  /// In tr, this message translates to:
  /// **'Öğretmenin adını, hangi ödevleri bitirdiğini ve derslerde hangi karta kadar geldiğini görür. Puanını, cevaplarını ve Hata defterini görmez. Sınıf arkadaşların adını görmez.'**
  String get classesWhatTeacherSees;

  /// No description provided for @classesTeaching.
  ///
  /// In tr, this message translates to:
  /// **'Öğrettiğin sınıflar'**
  String get classesTeaching;

  /// No description provided for @classesCreateHint.
  ///
  /// In tr, this message translates to:
  /// **'Yeni sınıfın adı (ör. 9-A)'**
  String get classesCreateHint;

  /// No description provided for @classesCreate.
  ///
  /// In tr, this message translates to:
  /// **'Sınıf oluştur'**
  String get classesCreate;

  /// No description provided for @classesCode.
  ///
  /// In tr, this message translates to:
  /// **'Kod: {code}'**
  String classesCode(String code);

  /// No description provided for @classesCounts.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci: {members} · Ödev: {assignments}'**
  String classesCounts(int members, int assignments);

  /// No description provided for @classShareCode.
  ///
  /// In tr, this message translates to:
  /// **'Öğrencilerine bu kodu ver: {code}'**
  String classShareCode(String code);

  /// No description provided for @classCopy.
  ///
  /// In tr, this message translates to:
  /// **'Kodu kopyala'**
  String get classCopy;

  /// No description provided for @classCopied.
  ///
  /// In tr, this message translates to:
  /// **'Kod kopyalandı.'**
  String get classCopied;

  /// No description provided for @classEditAssignments.
  ///
  /// In tr, this message translates to:
  /// **'Ödevleri düzenle'**
  String get classEditAssignments;

  /// No description provided for @classSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get classSave;

  /// No description provided for @classSaved.
  ///
  /// In tr, this message translates to:
  /// **'Ödevler kaydedildi.'**
  String get classSaved;

  /// No description provided for @classLessons.
  ///
  /// In tr, this message translates to:
  /// **'Dersler'**
  String get classLessons;

  /// No description provided for @classProblems.
  ///
  /// In tr, this message translates to:
  /// **'Problemler'**
  String get classProblems;

  /// No description provided for @classStudents.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenciler'**
  String get classStudents;

  /// No description provided for @classNoStudents.
  ///
  /// In tr, this message translates to:
  /// **'Henüz katılan yok. Kodu öğrencilerinle paylaş.'**
  String get classNoStudents;

  /// No description provided for @classUnnamed.
  ///
  /// In tr, this message translates to:
  /// **'(adsız)'**
  String get classUnnamed;

  /// No description provided for @classRemove.
  ///
  /// In tr, this message translates to:
  /// **'Sınıftan çıkar'**
  String get classRemove;

  /// No description provided for @classRemoveConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Bu öğrenci sınıftan çıkarılsın mı? ({name})'**
  String classRemoveConfirm(String name);

  /// No description provided for @classRemoveYes.
  ///
  /// In tr, this message translates to:
  /// **'Çıkar'**
  String get classRemoveYes;

  /// No description provided for @classHowFar.
  ///
  /// In tr, this message translates to:
  /// **'Derslerde nereye kadar geldiler'**
  String get classHowFar;

  /// No description provided for @classCardReached.
  ///
  /// In tr, this message translates to:
  /// **'Kart {card}: {n}/{total}'**
  String classCardReached(int card, int n, int total);

  /// No description provided for @classFinished.
  ///
  /// In tr, this message translates to:
  /// **'Bitiren: {n}/{total}'**
  String classFinished(int n, int total);

  /// No description provided for @classProblemStats.
  ///
  /// In tr, this message translates to:
  /// **'Bitiren {done} · üzerinde çalışan {started} · toplam {total}'**
  String classProblemStats(int done, int started, int total);

  /// No description provided for @classNothingAssigned.
  ///
  /// In tr, this message translates to:
  /// **'Henüz ödev vermedin. \"Ödevleri düzenle\" ile ders ve problem seç.'**
  String get classNothingAssigned;

  /// No description provided for @classDelete.
  ///
  /// In tr, this message translates to:
  /// **'Sınıfı sil'**
  String get classDelete;

  /// No description provided for @classDeleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Sınıf silinsin mi? Öğrenciler sınıftan çıkar; ilerlemeleri kendi hesaplarında kalır.'**
  String get classDeleteConfirm;

  /// No description provided for @classDeleteYes.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get classDeleteYes;

  /// No description provided for @classErrBadCode.
  ///
  /// In tr, this message translates to:
  /// **'Bu kodla bir sınıf bulunamadı.'**
  String get classErrBadCode;

  /// No description provided for @classErrNotTeacher.
  ///
  /// In tr, this message translates to:
  /// **'Sınıf açmak için öğretmen hesabı gerekiyor.'**
  String get classErrNotTeacher;

  /// No description provided for @classErrOwn.
  ///
  /// In tr, this message translates to:
  /// **'Kendi sınıfına öğrenci olarak katılamazsın.'**
  String get classErrOwn;

  /// No description provided for @classErrFull.
  ///
  /// In tr, this message translates to:
  /// **'Bu sınıf dolu.'**
  String get classErrFull;

  /// No description provided for @classErrTooManyJoined.
  ///
  /// In tr, this message translates to:
  /// **'En fazla 10 sınıfta olabilirsin.'**
  String get classErrTooManyJoined;

  /// No description provided for @classErrTooManyClasses.
  ///
  /// In tr, this message translates to:
  /// **'En fazla 20 sınıf açabilirsin.'**
  String get classErrTooManyClasses;

  /// No description provided for @classErrBadName.
  ///
  /// In tr, this message translates to:
  /// **'Sınıfa 1–60 karakterlik bir ad ver.'**
  String get classErrBadName;

  /// No description provided for @classErrTooMany.
  ///
  /// In tr, this message translates to:
  /// **'Biraz bekleyip tekrar dene.'**
  String get classErrTooMany;

  /// No description provided for @classErrGeneric.
  ///
  /// In tr, this message translates to:
  /// **'Bir şeyler ters gitti. Tekrar dene.'**
  String get classErrGeneric;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
