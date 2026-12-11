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

  @override
  String get backToDashboard => 'Dashboard\'a Dön';

  @override
  String get backToDashboardHint => 'Problemlere ve ilerlemene geri dön';

  @override
  String get readAloudStop => 'Okumayı durdur';

  @override
  String get readAloud => 'Sesli oku';

  @override
  String get close => 'Kapat';

  @override
  String get pageDashboard => 'Dashboard';

  @override
  String get pageDashboardHint => 'Ana ekran';

  @override
  String get pageProfile => 'Profil';

  @override
  String get pageProfileHint => 'İstatistikler ve ilerleme';

  @override
  String get pageAccessibility => 'Erişilebilirlik';

  @override
  String get pageAccessibilityHint =>
      'Sakin Mod, Odak Modu, yazı boyutu ve diğer ayarlar';

  @override
  String get paletteSearchHint => 'Konu, problem veya sayfa ara…';

  @override
  String get paletteNoResults => 'Sonuç bulunamadı.';

  @override
  String get paletteKeyMove => 'gez';

  @override
  String get paletteKeyOpen => 'aç';

  @override
  String paletteResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonuç',
    );
    return '$_temp0';
  }

  @override
  String get kindPage => 'Sayfa';

  @override
  String get kindTopic => 'Konu';

  @override
  String get kindProblem => 'Problem';

  @override
  String get difficultyEasy => 'Kolay';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Zor';

  @override
  String get presetCalmTitle => 'Sakin Mod';

  @override
  String get presetCalmDescription =>
      'Hareket, video ve parıltı yok. Doğru cevapta sade bir ✓ mesajı.';

  @override
  String get presetFocusTitle => 'Odak Modu';

  @override
  String get presetFocusDescription =>
      'Sade editör, tek kartlık ana ekran ve bulunduğun satırın vurgusu.';

  @override
  String get presetStepsTitle => 'Adım Adım';

  @override
  String get presetStepsDescription =>
      'Problemler küçük adımlara bölünür, ipuçları teker teker gelir, Koda kısa ve net konuşur.';

  @override
  String get choiceOn => 'Açık';

  @override
  String get choiceOff => 'Kapalı';

  @override
  String get setGroupLook => 'Görünüm ve hareket';

  @override
  String get setTheme => 'Tema';

  @override
  String get setThemeDesc =>
      'Koyu tema ışığa duyarlı gözleri dinlendirir. \"Sistem\" cihazının açık/koyu ayarını izler.';

  @override
  String get choiceSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get setTextSize => 'Yazı boyutu';

  @override
  String get setTextSizeDesc => 'Tüm sayfalardaki yazıları büyütür.';

  @override
  String get choiceNormal => 'Normal';

  @override
  String get textLarge => 'Büyük';

  @override
  String get textXLarge => 'Çok büyük';

  @override
  String get setReduceMotion => 'Hareketi azalt';

  @override
  String get setReduceMotionDesc =>
      'Sayfa geçişleri, kayarak gelen kartlar, videolar ve konfeti durur. \"Sistem\" cihazının ayarını izler.';

  @override
  String get setCalmVisuals => 'Sade görünüm';

  @override
  String get setCalmVisualsDesc =>
      'Arka plan videosu ve parıltılar olmaz, renkler yumuşar.';

  @override
  String get setCelebration => 'Doğru cevapta kutlama';

  @override
  String get setCelebrationDesc => 'Konfeti, sade bir ✓ mesajı ya da hiçbiri.';

  @override
  String get celebrationConfetti => 'Konfeti';

  @override
  String get choicePlain => 'Sade';

  @override
  String get setLineSpacing => 'Satır aralığı';

  @override
  String get setLineSpacingDesc =>
      'Okumayı kolaylaştırmak için satırları açar.';

  @override
  String get spacingRelaxed => 'Geniş';

  @override
  String get setReadingFont => 'Okuma dostu yazı tipi';

  @override
  String get setReadingFontDesc =>
      'Lexend: okuma akıcılığı için tasarlanmış, harfleri daha kolay ayırt edilen bir yazı tipi.';

  @override
  String get setGroupFocus => 'Odak';

  @override
  String get setEditorFocus => 'Sade editör';

  @override
  String get setEditorFocusDesc =>
      'Editör, Koda paneli kapalı açılır; yalnızca görev, kod ve terminal görünür. Koda üst çubukta bir tık uzakta.';

  @override
  String get setSimpleDashboard => 'Tek kartlık ana ekran';

  @override
  String get setSimpleDashboardDesc =>
      'Ana ekranda yalnızca sıradaki problem büyük bir kartta gösterilir. Tüm liste bir tık uzakta.';

  @override
  String get setLineHighlight => 'Bulunduğun satırı vurgula';

  @override
  String get setLineHighlightDesc =>
      'Editörde imlecin olduğu satır hafifçe renklenir; yerini kaybetmezsin.';

  @override
  String get setTaskCardOpen => 'Görev kartı açık başlasın';

  @override
  String get setTaskCardOpenDesc =>
      'Editörde görev metni ve beklenen çıktı en üstte açık durur.';

  @override
  String get setFocusTimer => 'Odak zamanlayıcısı';

  @override
  String get setFocusTimerDesc =>
      'Editörde üst çubuğa sakin bir sayaç ekler. Sen başlatırsın; dakika dakika ilerler, molada kalkmanı önerir. Durdurmanın cezası yok.';

  @override
  String get timer15 => '15 / 5 dk';

  @override
  String get timer25 => '25 / 5 dk';

  @override
  String get setMovementReminder => 'Hareket molası hatırlatıcısı';

  @override
  String get setMovementReminderDesc =>
      '40 dakika kesintisiz kod yazınca kısa bir mola önerir. 5 dakikalık ara molayı sıfırlar.';

  @override
  String get setGroupKoda => 'Koda ve ipuçları';

  @override
  String get setKodaTone => 'Koda\'nın üslubu';

  @override
  String get setKodaToneDesc =>
      'Sade: kısa, düz, somut cümleler; emoji, deyim ya da abartılı övgü yok. Sıcak: cesaretlendirici öğretmen.';

  @override
  String get toneWarm => 'Sıcak';

  @override
  String get tonePlain => 'Sade';

  @override
  String get setKodaLength => 'Cevap uzunluğu';

  @override
  String get setKodaLengthDesc => 'Kısa: en fazla 2–3 cümle.';

  @override
  String get lengthShort => 'Kısa';

  @override
  String get setProgressiveHints => 'İpuçları teker teker';

  @override
  String get setProgressiveHintsDesc =>
      'Önce yönlendirme, sonra satır, sonra neyin yanlış olduğu. Kodu hiç vermez; sonrakini sen istersin.';

  @override
  String get setStepChecklists => 'Adım adım problemler';

  @override
  String get setStepChecklistsDesc =>
      'Görev kartında problem 3-5 küçük adıma bölünür; işaretledikçe ilerleme çubuğu dolar. Koda sıradaki adıma odaklanır.';

  @override
  String get setShowToasts => 'Bilgi mesajları';

  @override
  String get setShowToastsDesc =>
      'Örneğin \"Son oturum\" bildirimi. Hata mesajları her zaman gösterilir.';

  @override
  String get setRotateTips => 'İpucu kartı kendiliğinden değişsin';

  @override
  String get setRotateTipsDesc => 'Kapalıyken ipucu sen istediğinde değişir.';

  @override
  String get setGroupPressure => 'Baskıyı azalt';

  @override
  String get setShowStreak => 'Günlük seriyi göster';

  @override
  String get setShowStreakDesc =>
      'Kapalıyken seri sayacı ve gün noktaları görünmez.';

  @override
  String get setRestDays => 'Dinlenme günü';

  @override
  String get setRestDaysDesc =>
      'Haftada bir gün ara vermek seriyi bozmaz. O gün haftalık satırda ay simgesiyle görünür.';

  @override
  String get setShowLeaderboard => 'Liderlik tablosunu göster';

  @override
  String get setShowLeaderboardDesc => 'Kapalıyken sıralama kartı görünmez.';

  @override
  String get setHideMe => 'Beni sıralamada gösterme';

  @override
  String get setHideMeDesc =>
      'Adın liderlik tablosunda kimseye görünmez; sıralama senden sonrakilerle devam eder.';

  @override
  String get setGroupReading => 'Okuma';

  @override
  String get setReadAloud => 'Sesli okuma';

  @override
  String get setReadAloudDesc =>
      'Görev metninin ve Koda\'nın cevaplarının yanına bir hoparlör düğmesi ekler; tarayıcının Türkçe sesiyle okur. Metin cihazından çıkmaz. Cihazında Türkçe ses yoksa düğme görünmez.';

  @override
  String get setBannerSubtitle =>
      'KodLearn\'ü sana uygun hâle getir. Değişiklikler hemen uygulanır.';

  @override
  String get setResetDefaults => 'Varsayılanlara dön';

  @override
  String get setActiveModes => 'Açık modlar';

  @override
  String get none => 'Yok';

  @override
  String get setChangedCount => 'Değişen ayar';

  @override
  String get setDefault => 'Varsayılan';

  @override
  String get setSettings => 'Ayarlar';

  @override
  String get setSettingsHint => 'Hazır modlar ve tüm erişilebilirlik ayarları';

  @override
  String get setResetBody => 'Tüm erişilebilirlik ayarların ilk hâline döner.';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get setReset => 'Sıfırla';

  @override
  String get setPresets => 'Hazır Modlar';

  @override
  String get setPresetsDesc =>
      'Bir mod birkaç ayarı birlikte açar. İstediğin kadar modu birleştirebilir, sonra tek tek değiştirebilirsin.';

  @override
  String get presetBadgeOn => 'AÇIK';

  @override
  String get presetBadge => 'HAZIR MOD';

  @override
  String setGroupChanged(int count) {
    return '$count değişti';
  }

  @override
  String get comingSoon => 'Yakında';

  @override
  String get setChangedTitle => 'Değişen Ayarlar';

  @override
  String get setAllDefault => 'Tüm ayarlar varsayılan.';

  @override
  String get ready => 'Hazır';

  @override
  String setComingSoonDesc(int count) {
    return '\"Yakında\" yazan $count ayar henüz hazır değil. Bir mod seçersen onlar da kaydedilir ve hazır olduklarında kendiliğinden çalışır.';
  }

  @override
  String get setShortcut => 'Kısayol';

  @override
  String get setShortcutDesc =>
      'Her sayfadan bu ekrana gelmek için kısayola bas ve \"Erişilebilirlik\" yaz.';

  @override
  String get authFillAll => 'Lütfen tüm alanları doldurun.';

  @override
  String get authEmailPasswordEmpty => 'Email ve şifre boş olamaz.';

  @override
  String get errorGeneric => 'Bir hata oluştu.';

  @override
  String get authEnterEmail => 'E-posta adresi gir.';

  @override
  String get authInvalidEmail => 'Geçersiz e-posta adresi.';

  @override
  String get authTooMany =>
      'Çok sık deneme yapıldı. Birkaç dakika sonra tekrar dene.';

  @override
  String get errorConnection => 'Bağlantı hatası.';

  @override
  String get authRegisterTitle => 'Aramıza Katıl';

  @override
  String get authLoginTitle => 'Tekrar Hoş Geldin';

  @override
  String get authRegisterSubtitle => 'KodLearn\'de yeni bir hesap oluştur';

  @override
  String get authLoginSubtitle => 'KodLearn\'e giriş yap';

  @override
  String get authFirstName => 'Ad';

  @override
  String get authLastName => 'Soyad';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Şifre';

  @override
  String get authForgotLink => 'Şifremi unuttum?';

  @override
  String get authRegister => 'Kayıt Ol';

  @override
  String get authLogin => 'Giriş Yap';

  @override
  String get authHaveAccount => 'Zaten hesabın var mı? ';

  @override
  String get authNoAccount => 'Hesabın yok mu? ';

  @override
  String get authForgotTitle => 'Şifreni mi Unuttun?';

  @override
  String get authForgotBody =>
      'Hesabına bağlı e-posta adresini gir; sıfırlama bağlantısını oraya göndereceğiz.';

  @override
  String get authSendLink => 'Bağlantı Gönder';

  @override
  String get authRemembered => 'Hatırladın mı? ';

  @override
  String get authSentTitle => 'Bağlantıyı Gönderdik';

  @override
  String get authBackToLogin => 'Giriş Ekranına Dön';

  @override
  String get heroBadge => 'C ile sıfırdan ileri seviyeye';

  @override
  String get heroSubtitle =>
      'Adım adım problemler, anlık geri bildirim ve seninle birlikte büyüyen bir yolculuk.';

  @override
  String get back => 'Geri';

  @override
  String get authShowPassword => 'Şifreyi göster';

  @override
  String get authHidePassword => 'Şifreyi gizle';

  @override
  String get verifyNotYet =>
      'Henüz doğrulanmamış görünüyor — mailindeki linke tıkladığından emin ol.';

  @override
  String get verifyResent => 'Doğrulama maili tekrar gönderildi.';

  @override
  String get verifyTitle => 'E-postanı Doğrula';

  @override
  String get verifySentTo => 'Doğrulama bağlantısını şu adrese gönderdik:';

  @override
  String get verifyChecking => 'Kontrol ediliyor…';

  @override
  String get verifyDone => 'Doğruladım, kontrol et';

  @override
  String get verifyResend => 'Tekrar gönder';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get tourLabel => 'Tanıtım turu';

  @override
  String tourStepOf(int step, int total) {
    return '$step / $total';
  }

  @override
  String get tourSkipForNow => 'Şimdilik geç';

  @override
  String get tourSkip => 'Atla';

  @override
  String get tourStart => 'Hadi başlayalım';

  @override
  String get tourNext => 'İleri';

  @override
  String get authSentBefore => 'Şifre sıfırlama bağlantısını ';

  @override
  String get authSentYourEmail => 'e-posta adresine';

  @override
  String get authSentAfter =>
      ' gönderdik. Mailini kontrol ederek yeni bir şifre belirleyebilirsin.';

  @override
  String get heroLine1 => 'Kodlama dünyasını\nkeşfet, geleceğini\n';

  @override
  String get heroLine2 => 'şekillendir.';

  @override
  String get verifyHowTo =>
      'Mailindeki linke tıkladıktan sonra \"Doğruladım\" butonuna bas — doğrulamayı algıladığımızda otomatik devam edeceğiz.';

  @override
  String get tourTopicsTitle => 'Konuları keşfet';

  @override
  String get tourTopicsBody =>
      'Sol kenardaki \'C Programlama\' menüsünden bölümleri açabilir, her konunun teori sayfasına gidebilirsin.';

  @override
  String get tourTopicsHighlight => 'Bu menüden konuları keşfet';

  @override
  String get tourProblemsTitle => 'Problemleri çöz';

  @override
  String get tourProblemsBody =>
      'Merkezdeki problem listesinden seçtiğin soruyu açıp editörde C kodunu yaz. Her doğru cevap puan kazandırır.';

  @override
  String get tourProblemsHighlight => 'Problemleri buradan çöz';

  @override
  String get tourKodaTitle => 'Koda\'ya sor';

  @override
  String get tourKodaBody =>
      'Editörde takılırsan sağdaki Koda asistanına soru sorabilir, \'İpucu Al\' butonuyla satır bazında ipucu isteyebilirsin.';

  @override
  String get tourKodaHighlight => 'Koda\'ya soru sor';

  @override
  String get tourStreakTitle => 'Serini koru';

  @override
  String get tourStreakBody =>
      'Her gün uğradığında günlük seri büyür. Sağ kenardaki ateş simgesi kaç gün üst üste çalıştığını gösterir.';

  @override
  String get tourStreakHighlight => 'Kazandıkça seri büyür';

  @override
  String get tourModesTitle => 'Nasıl çalışmayı seversin?';

  @override
  String get tourModesBody =>
      'İstersen bir ya da birkaç mod seç; hemen uygulanır. Bunlar bir tanı ya da etiket değil, yalnızca KodLearn\'ün görünüşünü ve davranışını değiştirir. Erişilebilirlik sayfasından istediğin zaman değiştirebilirsin.';

  @override
  String get tourModesHighlight => 'Seçmek tamamen isteğe bağlı';

  @override
  String get levelBeginner => 'Başlangıç';

  @override
  String get levelIntermediate => 'Orta Seviye';

  @override
  String get levelAdvanced => 'İleri Seviye';

  @override
  String pointsShort(int score) {
    return '$score p';
  }

  @override
  String get courseTitle => 'C Programlama';

  @override
  String get filters => 'Filtreler';

  @override
  String get filterCompleted => 'Tamamlandı';

  @override
  String get filterLocked => 'Kilitli';

  @override
  String get currentLevel => 'Mevcut Seviye';

  @override
  String get completedCount => 'Tamamlanan';

  @override
  String get showAllProblems => 'Tüm problemleri göster';

  @override
  String get backToNextStep => 'Sıradaki adıma dön';

  @override
  String get problems => 'Problemler';

  @override
  String get noProblemsInChapter => 'Bu bölüme ait problem bulunamadı.';

  @override
  String streakTitle(int days) {
    return '🔥 $days Günlük Seri';
  }

  @override
  String get restDay => 'Dinlenme günü';

  @override
  String get restDayYesterday => 'Dün dinlenme günündü; serin korundu.';

  @override
  String get kodaTipTitle => 'Koda\'dan İpucu';

  @override
  String get nextTip => 'Sonraki ipucu';

  @override
  String get quickReference => 'Hızlı Hatırlatıcı';

  @override
  String get leaderboard => 'Liderlik Tablosu';

  @override
  String get noDataYet => 'Henüz veri yok.';

  @override
  String get hiddenFromRanking => 'Sen sıralamada görünmüyorsun.';

  @override
  String get lockedChapter => 'Kilitli Bölüm';

  @override
  String get quickTip1 =>
      'C programlamada pointerlar bellek yönetiminin temelidir. Verinin adresini tutarlar.';

  @override
  String get quickTip2 =>
      '`scanf` kullanırken değişkenin adresini (&) vermeyi unutma.';

  @override
  String get quickTip3 =>
      '`malloc` ile aldığın belleği `free` ile mutlaka geri ver.';

  @override
  String get quickTip4 =>
      'Dizi adı, dizinin ilk elemanına işaret eden bir pointer gibi davranır.';

  @override
  String get quickTip5 =>
      'String\'lerin sonunda \'\\0\' (null terminator) karakteri vardır.';

  @override
  String get quickTip6 =>
      'Fonksiyona pointer geçerek değişkeni doğrudan değiştirebilirsin.';

  @override
  String get quickTip7 =>
      '`const` ile pointer\'ın işaret ettiği değeri salt-okunur yapabilirsin.';

  @override
  String get quickTip8 =>
      '`printf`\'te yanlış format tutucusu kullanmak (örn. %d yerine %f) tanımsız davranıştır.';

  @override
  String get quickTip9 =>
      '`switch-case`\'de her case sonuna `break` koymayı unutma, yoksa fall-through olur.';

  @override
  String get quickTip10 =>
      'Struct\'lar ilişkili verileri tek bir tip altında toplamak için kullanılır.';

  @override
  String get weekdayLetters => 'P,S,Ç,P,C,C,P';

  @override
  String get topicExplanationSoon =>
      'Bu konunun ayrıntılı açıklaması yakında burada olacak. Temel kavramlar, sentaks ve C dilindeki kullanımı adım adım anlatılacak.';

  @override
  String get topicWalkthroughSoon =>
      'Bu bölüme yakında çoklu adımlı, görsel destekli bir anlatım eklenecek. Şimdilik bir yer tutucu.';

  @override
  String get topicCodeSoon => 'Örnek kod bloğu yakında buraya eklenecek.';

  @override
  String get topicExplanation => 'Konu Açıklaması';

  @override
  String get topicExampleCode => 'Örnek Kod';

  @override
  String get topicWalkthrough => 'Detaylı Anlatım';

  @override
  String get topicId => 'Konu Kimliği';

  @override
  String get topicPracticeTitle => 'Pratik yapmaya hazır mısın?';

  @override
  String get topicPracticeBody =>
      'Dashboard\'daki problemlerle bu konuyu pekiştir.';

  @override
  String get topicNotFound => 'Konu bulunamadı';

  @override
  String topicNotFoundBody(String id) {
    return 'Bu kimlikte bir konu yok: \"$id\".';
  }

  @override
  String get profileNoAccess => 'Profil verilerine erişim izni yok.';

  @override
  String get profileLoadFailed =>
      'Profil yüklenemedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get tryAgain => 'Tekrar Dene';

  @override
  String get profileEdit => 'Profili Düzenle';

  @override
  String get profileDeleteMine => 'Hesabımı Sil';

  @override
  String get save => 'Kaydet';

  @override
  String get profileDeleteTitle => 'Hesabı Sil';

  @override
  String get profileDeleteBody =>
      'Hesabını silmek istediğine emin misin? Bu işlem geri alınamaz.';

  @override
  String get profileDeleteConfirm => 'Evet, Sil';

  @override
  String get profileDeleteFailed =>
      'Hesap silinemedi. Çıkış yapıp tekrar giriş yaptıktan sonra dene.';

  @override
  String problemsDoneOf(int done, int total) {
    return '$done / $total problem';
  }

  @override
  String get chapterDone => '✓ Tamam';

  @override
  String get overallProgress => 'Genel İlerleme';

  @override
  String overallProgressLabel(int percent) {
    return 'Genel ilerleme yüzde $percent';
  }

  @override
  String get difficultySplit => 'Zorluk Dağılımı';

  @override
  String difficultyDoneLabel(String difficulty, int done, int total) {
    return '$difficulty: $done / $total tamamlandı';
  }

  @override
  String get recentlyCompleted => 'Son Tamamlananlar';

  @override
  String get noCompletedYet => 'Henüz tamamlanan problem yok.';

  @override
  String get myProfile => 'Profilim';

  @override
  String get totalScore => 'Toplam Puan';

  @override
  String get dailyStreak => 'Günlük Seri';

  @override
  String daysCount(int days) {
    return '$days gün';
  }

  @override
  String get progress => 'İlerleme';

  @override
  String get progressHint => 'Aktiviten ve bölüm bölüm ilerlemen';

  @override
  String get chapterProgress => 'Bölüm İlerlemesi';

  @override
  String get activity => 'Aktivite';

  @override
  String activityLastYear(int count) {
    return 'Son 12 ay · $count aktivite';
  }

  @override
  String activityOnDay(String date, int count) {
    return '$date • $count aktivite';
  }

  @override
  String get activityLess => 'Az';

  @override
  String get activityMore => 'Çok';

  @override
  String get diffNoOutput => 'Programın hiçbir şey yazdırmadı.';

  @override
  String get diffSlightly => 'Çıktın beklenenden biraz farklı.';

  @override
  String diffOneLine(int line) {
    return '$line. satırda fark var.';
  }

  @override
  String diffManyLines(int count, int line) {
    return '$count satırda fark var, ilki $line. satırda.';
  }

  @override
  String diffMissing(int count) {
    return 'Çıktında $count satır eksik.';
  }

  @override
  String diffExtra(int count) {
    return 'Çıktında fazladan $count satır var.';
  }

  @override
  String get diffAlmost => 'Neredeyse! ';

  @override
  String diffExtraAtEnd(String text) {
    return 'Satırın sonunda fazladan $text var.';
  }

  @override
  String diffMissingAtEnd(String text) {
    return 'Satırın sonunda $text eksik.';
  }

  @override
  String diffMissingSpace(int col) {
    return '$col. karakterde boşluk eksik.';
  }

  @override
  String diffExtraSpace(int col) {
    return '$col. karakterde fazladan boşluk var.';
  }

  @override
  String diffWrongChar(int col, String expected, String actual) {
    return '$col. karakterde $expected yerine $actual var.';
  }

  @override
  String get diffSpaceWord => 'boşluk';

  @override
  String get taskLoading => 'Görev yükleniyor…';

  @override
  String get taskHide => 'Görevi gizle';

  @override
  String get taskShow => 'Görevi göster';

  @override
  String get task => 'Görev';

  @override
  String get hide => 'Gizle';

  @override
  String get show => 'Göster';

  @override
  String taskReadAloud(String task, String output) {
    return '$task Beklenen çıktı: $output.';
  }

  @override
  String get expectedOutput => 'Beklenen çıktı';

  @override
  String taskShowWithSteps(String progress) {
    return 'Görevi göster, $progress adım';
  }

  @override
  String get steps => 'Adımlar';

  @override
  String get stepsAllDone => 'Tüm adımlar tamam';

  @override
  String stepsCount(int done, int total) {
    return '$done/$total adım';
  }

  @override
  String stepsProgressLabel(int done, int total) {
    return 'Adım ilerlemesi: $done / $total';
  }

  @override
  String get statusIdleWithTask =>
      'Kodunu yaz ve Çalıştır\'a bas. Beklenen çıktı Görev kartında.';

  @override
  String get statusIdle => 'Kodunu yaz ve Çalıştır\'a bas.';

  @override
  String get statusRunning => 'Program çalışıyor…';

  @override
  String get statusGrading => 'Çıktın kontrol ediliyor…';

  @override
  String get statusGradeFailed =>
      'Kodun değerlendirilemedi. Tekrar çalıştırmayı dene.';

  @override
  String statusLookAtLine(int line) {
    return ' $line. satıra bak.';
  }

  @override
  String statusCompileError(String where) {
    return 'Kod henüz derlenmiyor.$where Derleyicinin mesajı terminalde.';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get statusRuntimeError =>
      'Program bir hatayla durdu ya da 10 saniyede bitmedi. Ayrıntı terminalde.';

  @override
  String get statusRan => 'Program çalıştı.';

  @override
  String get statusNoteContains =>
      ' Beklenen çıktı, yazdırdıklarının içinde bulundu.';

  @override
  String get statusNoteCase => ' Büyük/küçük harf farkı önemsenmedi.';

  @override
  String get statusPoints => ' +10 puan';

  @override
  String statusSolvedFull(String points, String note) {
    return 'Tebrikler! Problemi tamamladın!$points 🎉$note';
  }

  @override
  String statusSolvedQuiet(String points, String note) {
    return 'Doğru! Problemi tamamladın.$points$note';
  }

  @override
  String statusSolvedOff(String points, String note) {
    return 'Doğru.$points$note';
  }

  @override
  String get showDifference => 'Farkı göster';

  @override
  String get compareNoExpected =>
      'Bu kod için karşılaştırılacak bir beklenen çıktı yok.';

  @override
  String get compareBeforeRun =>
      'Kodunu çalıştırdığında çıktın burada beklenen çıktıyla satır satır karşılaştırılır.';

  @override
  String get compareStopped =>
      'Program çıktı üretemeden durdu. Hata mesajı Terminal sekmesinde.';

  @override
  String get compareMatches => 'Çıktın beklenen çıktıyla eşleşiyor.';

  @override
  String get compareExpected => 'Beklenen';

  @override
  String get compareYours => 'Senin çıktın';

  @override
  String get compareExtraLine => '(fazla satır)';

  @override
  String get compareMissingLine => '(eksik satır)';

  @override
  String get compareEmptyLine => '(boş satır)';

  @override
  String get allOpenSolved => 'Açık olan tüm problemleri çözdün!';

  @override
  String get allOpenSolvedBody =>
      'Yeni problemler, bir bölümün kolay ve orta problemlerini bitirdikçe açılır. Tüm listeye bakabilirsin.';

  @override
  String get nextStepBadge => 'SIRADAKİ ADIM';

  @override
  String get continueAction => 'Devam et';

  @override
  String get start => 'Başla';

  @override
  String get chapterProgressShort => 'Bölüm ilerlemesi';

  @override
  String chapterProgressLabel(int done, int total) {
    return 'Bölüm ilerlemesi: $done / $total';
  }

  @override
  String get resumeTitle => 'Kaldığın yerden devam et';

  @override
  String get kodaShowUnread => 'Koda panelini göster, yeni mesaj var';

  @override
  String get kodaShow => 'Koda panelini göster';

  @override
  String timerPaused(int minutes) {
    return 'Duraklatıldı · $minutes dk';
  }

  @override
  String timerFocus(int minutes) {
    return 'Odak · $minutes dk';
  }

  @override
  String get timerBreakTime => 'Mola zamanı';

  @override
  String timerBreak(int minutes) {
    return 'Mola · $minutes dk';
  }

  @override
  String timerStart(int minutes) {
    return 'Odak süresini başlat ($minutes dk)';
  }

  @override
  String get timerPause => 'Duraklat';

  @override
  String timerStartBreak(int minutes) {
    return 'Molaya başla ($minutes dk)';
  }

  @override
  String get timerFinish => 'Bitir';

  @override
  String get timerSkipBreak => 'Molayı atla';

  @override
  String get timerEndBreak => 'Molayı bitir';

  @override
  String get breakOver => 'Mola bitti. Hazır olduğunda devam edebilirsin.';

  @override
  String movementReminder(int minutes) {
    return '$minutes dakikadır çalışıyorsun. Kısa bir mola? Kalk, biraz hareket et.';
  }

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get startBreak => 'Molaya başla';

  @override
  String sessionRestored(String when) {
    return 'Son oturumundaki kod geri yüklendi ($when).';
  }

  @override
  String connectionErrorDetail(String error) {
    return 'Bağlantı hatası: $error';
  }

  @override
  String get hintFailed => 'İpucu alınamadı. Tekrar dene.';

  @override
  String get codeEditorTitle => 'Kod Editörü';

  @override
  String percent(int value) {
    return '%$value';
  }

  @override
  String hintTooltip(String key) {
    return 'İpucu al ($key + Shift + Enter)';
  }

  @override
  String nextHintButton(int level, int max) {
    return 'Sonraki İpucu ($level/$max)';
  }

  @override
  String get getHint => 'İpucu Al';

  @override
  String runTooltip(String key) {
    return 'Çalıştır ($key + Enter)';
  }

  @override
  String get running => 'Çalışıyor…';

  @override
  String get run => 'Çalıştır';

  @override
  String get codeEditorLabel => 'Kod editörü';

  @override
  String codeEditorHint(String key) {
    return 'Girinti için Tab, editörden çıkmak için Esc. Çalıştırmak için $key + Enter.';
  }

  @override
  String get codeEditorPlaceholder => '// C kodunu buraya yaz...';

  @override
  String get tabTerminal => 'TERMINAL';

  @override
  String get tabCompare => 'KARŞILAŞTIRMA';

  @override
  String get clear => 'Temizle';

  @override
  String get terminalIdle => 'Çalıştır butonuna bas...';

  @override
  String get kodaSubtitle => 'C Programlama Eğitmeni';

  @override
  String get online => 'Çevrimiçi';

  @override
  String get kodaHide => 'Koda panelini gizle';

  @override
  String get kodaEmpty => 'Kodu çalıştır veya\nbana bir şey sor!';

  @override
  String get kodaThinking => 'Koda düşünüyor…';

  @override
  String hintLevel(int level, int max) {
    return 'İpucu $level/$max';
  }

  @override
  String get nextHint => 'Bir sonraki ipucu';

  @override
  String get kodaInputHint => 'Koda\'ya bir şey sor…';

  @override
  String get send => 'Gönder';

  @override
  String get runningShort => 'Çalışıyor';

  @override
  String breakDialogBody(int work, int rest) {
    return '$work dakika odaklandın. $rest dakika kalk, biraz hareket et, su iç. Kodun burada seni bekliyor.';
  }

  @override
  String get starterGreeting => 'Merhaba Dunya!';

  @override
  String get readAloudCodeExample => 'kod örneği';

  @override
  String get progressRingDone => 'tamam';

  @override
  String get lessonTitle => 'Ders';

  @override
  String lessonCardOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String lessonCardLabel(int current, int total) {
    return 'Kart $current / $total';
  }

  @override
  String lessonGoToCard(int number) {
    return '$number. karta git';
  }

  @override
  String get lessonPrev => 'Önceki';

  @override
  String get lessonNext => 'Sonraki';

  @override
  String get lessonFinish => 'Dersi bitir';

  @override
  String get lessonKeysHint =>
      '← → tuşlarıyla da kartlar arasında geçebilirsin.';

  @override
  String get lessonDoneTitle => 'Ders tamamlandı!';

  @override
  String get lessonDoneBody => 'Şimdi öğrendiklerini bir problemde dene.';

  @override
  String lessonPointsEarned(int points) {
    return '+$points puan';
  }

  @override
  String get lessonAlreadyDone => 'Bu dersi daha önce bitirmiştin.';

  @override
  String get lessonRestart => 'Baştan başla';

  @override
  String get lessonToProblems => 'Problemlere geç';

  @override
  String get lessonFinishedMark => 'Ders bitti';

  @override
  String lessonEditableCode(String key) {
    return 'Düzenlenebilir kod. Çalıştırmak için $key + Enter, kod alanından çıkmak için Esc.';
  }

  @override
  String get lessonOutput => 'Çıktı';

  @override
  String get lessonNoOutput => '(Program hiçbir şey yazdırmadı.)';

  @override
  String get lessonInputHint => 'Program girdi bekliyor: yaz ve Enter\'a bas';

  @override
  String get lessonStop => 'Durdur';

  @override
  String get lessonResetCode => 'Örneğe dön';

  @override
  String get lessonEdited => 'düzenlendi';

  @override
  String get lessonChallengeTitle => 'Sıra sende';

  @override
  String get lessonChallengePass => 'Doğru! Çıktın beklenen çıktıyla aynı.';

  @override
  String get lessonCompileProblem =>
      'Kod henüz derlenmiyor. Derleyicinin mesajı aşağıda.';

  @override
  String get lessonRunUnavailable =>
      'Kod şu an çalıştırılamadı. Bağlantını kontrol edip tekrar dene.';

  @override
  String get predictTitle => 'Tahmin et';

  @override
  String get predictPrompt => 'Bu program ne yazdırır?';

  @override
  String get predictTypeHint => 'Tahminini yaz';

  @override
  String get predictReveal => 'Çalıştır ve gör';

  @override
  String get predictYourGuess => 'Tahminin';

  @override
  String get predictActual => 'Gerçek çıktı';

  @override
  String get predictRight => 'Tahminin doğru!';

  @override
  String get predictDifferent =>
      'Tahminin biraz farklıydı; sorun değil. İkisini yan yana karşılaştır.';

  @override
  String get quizTitle => 'Kısa soru';

  @override
  String get quizRight => 'Doğru!';

  @override
  String get quizNotQuite => 'Tam değil.';

  @override
  String quizOptionLabel(String option, int number) {
    return '$option. Seçenek $number';
  }

  @override
  String get fillGapTitle => 'Boşluğu doldur';

  @override
  String fillGapBlank(int number) {
    return '$number. boşluk';
  }

  @override
  String get fillGapAllRight => 'Hepsi doğru!';

  @override
  String fillGapSomeRight(int right, int total) {
    return '$right/$total boşluk doğru. İşaretli olana tekrar bak.';
  }

  @override
  String get checkAnswer => 'Kontrol et';

  @override
  String get showAnswer => 'Cevabı göster';

  @override
  String get lessonHint => 'İpucu';

  @override
  String get lessonNextHint => 'Sonraki ipucu';

  @override
  String get spotBugTitle => 'Hatayı bul';

  @override
  String get spotBugPrompt =>
      'Hatalı satıra dokun ya da ok tuşlarıyla seçip Enter\'a bas.';

  @override
  String get spotBugFound => 'Buldun!';

  @override
  String get spotBugNotThis =>
      'Bu satır doğru görünüyor. Başka bir satıra bak.';

  @override
  String spotBugLineLabel(int number, String code) {
    return '$number. satır: $code';
  }

  @override
  String get lessonKodaExplain => 'Farklı anlat';

  @override
  String get lessonKodaAsk => 'Bu örneği sor';

  @override
  String get lessonKodaAskHint => 'Koda\'ya bu kartla ilgili bir soru sor…';

  @override
  String get lessonKodaUnavailable =>
      'Koda\'ya şu an ulaşılamıyor. Biraz sonra tekrar dene.';

  @override
  String get reflectTitle => 'Kendi cümlenle';

  @override
  String get reflectHint => 'Bir iki cümleyle yaz…';

  @override
  String get reflectSend => 'Koda\'ya göster';

  @override
  String get lessonKodaHide => 'Koda\'yı kapat';

  @override
  String get lessonPracticeTitle => 'Şimdi pratik yap';

  @override
  String lessonRefresher(String card) {
    return 'Hatırlatma: $card';
  }

  @override
  String get lessonRefresherHint => 'Bu problemin dayandığı ders kartını açar.';

  @override
  String get lessonSimpler => 'Daha basit anlat';

  @override
  String get glossaryTitle => 'Sözlük';

  @override
  String get glossarySubtitle =>
      'C\'de sık geçen kelimeler, kısa açıklamalarıyla.';

  @override
  String get glossarySearch => 'Terim ara…';

  @override
  String get glossaryNoMatch => 'Bu aramayla eşleşen terim yok.';

  @override
  String get glossaryOpen => 'Sözlükte aç';

  @override
  String glossaryTermLabel(String term) {
    return '$term, sözlük terimi';
  }

  @override
  String glossaryCount(int count) {
    return '$count terim';
  }

  @override
  String get pageGlossaryHint => 'Kelimeler ve kısa açıklamaları';

  @override
  String get traceTitle => 'Adım adım izle';

  @override
  String traceStepOf(int step, int total) {
    return 'Adım $step / $total';
  }

  @override
  String traceStepLabel(int step, int total, int line) {
    return 'Adım $step / $total: $line. satır çalıştı.';
  }

  @override
  String get traceNext => 'İleri';

  @override
  String get traceBack => 'Geri';

  @override
  String get traceRestart => 'Başa dön';

  @override
  String get tracePlay => 'Oynat';

  @override
  String get tracePause => 'Duraklat';

  @override
  String get traceVariables => 'Değişkenler';

  @override
  String get traceNoVars => 'Henüz değişken yok.';

  @override
  String get traceChanged => 'değişti';

  @override
  String get traceJump => 'Adıma git';

  @override
  String get traceIntro =>
      'İleri\'ye bas: her adımda bir satır çalışır, değişkenler ve çıktı güncellenir.';

  @override
  String get memTitle => 'Bellek';

  @override
  String get memStack => 'Stack (yerel değişkenler)';

  @override
  String get memHeap => 'Heap (malloc ile ayrılan)';

  @override
  String get memFreed => 'serbest bırakıldı';

  @override
  String memBytes(int n) {
    return '$n bayt';
  }

  @override
  String memPointsTo(String name, String target) {
    return '$name şunu gösteriyor: $target';
  }

  @override
  String memPointsNull(String name) {
    return '$name hiçbir yeri göstermiyor (NULL)';
  }

  @override
  String get memDangling => 'serbest bırakılmış bir bloğu gösteriyor';

  @override
  String memAddress(String addr) {
    return 'adres $addr';
  }

  @override
  String get memEmpty => 'Henüz bellekte bir şey yok.';

  @override
  String get memShortAddresses =>
      'Adresler kısaltıldı; gerçek adresler daha uzundur.';

  @override
  String get lessonLeftTitle => 'Neredeyse bitti!';

  @override
  String get lessonLeftBody =>
      'Dersi bitirmek için bu alıştırmaları birer kez dene. Doğru olmaları gerekmiyor.';

  @override
  String lessonLeftItem(int card, String title, String task) {
    return '$card. $title: $task';
  }

  @override
  String get lessonTaskRun => 'Örneği çalıştır';

  @override
  String get lessonTaskChallenge => 'Görevi dene';

  @override
  String get lessonTaskPredict => 'Tahminini kontrol et';

  @override
  String get lessonTaskQuiz => 'Soruyu cevapla';

  @override
  String get lessonTaskFillGap => 'Boşlukları doldur';

  @override
  String get lessonTaskSpotBug => 'Hatayı bul';

  @override
  String get lessonTaskTrace => 'Adım adım izle, sonuna kadar';

  @override
  String get pgPrintfTitle => 'printf tezgâhı';

  @override
  String get pgFormat => 'Biçim';

  @override
  String get pgValue => 'Değer';

  @override
  String get pgSpaces =>
      '· bir boşluk demek; köşeli parantezler çıktının başını ve sonunu gösterir.';

  @override
  String get pgRealRun => 'Gerçek çalıştırmayla kontrol et';

  @override
  String get pgRealSame => 'Gerçek program da aynısını yazdı.';

  @override
  String pgRealDiff(String out) {
    return 'Gerçek program farklı yazdı: $out';
  }

  @override
  String get pgRealUnavailable =>
      'Şu an kod çalıştırılamıyor; uygulamanın sonucu yine de doğru olmalı.';

  @override
  String get pgNeedInt => 'Bir tam sayı yaz (örneğin 42).';

  @override
  String get pgNeedReal => 'Bir sayı yaz (örneğin 3.14).';

  @override
  String get pgNeedChar => 'Bir karakter yaz.';

  @override
  String pgPartWidth(int n) {
    return 'en az $n karakter';
  }

  @override
  String get pgPartLeft => 'sola yaslı';

  @override
  String get pgPartRight => 'sağa yaslı';

  @override
  String get pgPartZero => 'boşluklar yerine 0';

  @override
  String get pgPartPlus => 'işaret her zaman yazılır';

  @override
  String pgPartDecimals(int n) {
    return 'noktadan sonra $n basamak';
  }

  @override
  String pgPartMaxChars(int n) {
    return 'en fazla $n karakter';
  }

  @override
  String get pgPartHex => '16\'lık tabanda';

  @override
  String get pgPartOctal => '8\'lik tabanda';

  @override
  String get pgPartExp => 'üslü gösterim';

  @override
  String get pgPartPercent => '% işaretinin kendisi';

  @override
  String get pgLoopTitle => 'Döngü kaydırıcıları';

  @override
  String get pgStart => 'Başlangıç';

  @override
  String get pgEnd => 'Bitiş';

  @override
  String get pgStep => 'Adım';

  @override
  String get pgCondition => 'Koşul';

  @override
  String pgLoopRuns(int n) {
    return '$n tur';
  }

  @override
  String get pgLoopNever => 'Koşul en baştan yanlış: döngü hiç çalışmaz.';

  @override
  String pgLoopAfter(String name, int value) {
    return 'Döngüden sonra $name = $value';
  }

  @override
  String get pgLoopTooLong =>
      '50 turdan sonra durdurduk: bu döngü çok uzun ya da hiç bitmiyor.';

  @override
  String pgDecrease(String label) {
    return '$label azalt';
  }

  @override
  String pgIncrease(String label) {
    return '$label artır';
  }

  @override
  String get pgIfTitle => 'if / else akışı';

  @override
  String get pgYes => 'evet';

  @override
  String get pgNo => 'hayır';

  @override
  String pgIfValue(String name) {
    return '$name değeri';
  }

  @override
  String pgIfPrints(String name, int value, String result) {
    return '$name = $value olduğunda program $result yazar.';
  }

  @override
  String get pgPrecTitle => 'Öncelik adım adım';

  @override
  String get pgPrecOwn => 'Kendi ifadeni yaz';

  @override
  String get pgPrecInvalid =>
      'Bu ifadeyi okuyamadım. Sayılar, + - * / %, < > <= >= == != ve parantez kullanabilirsin.';

  @override
  String get pgPrecDivZero => 'Sıfıra bölme: C\'de bu bir hata.';

  @override
  String pgPrecDone(int value) {
    return 'Sonuç: $value';
  }

  @override
  String get pgPrecTree => 'İfade ağacı';

  @override
  String get pgWhyParens => 'Parantez içi önce hesaplanır.';

  @override
  String get pgWhyUnary => 'Önce eksi işareti uygulanır.';

  @override
  String get pgWhyMultiply =>
      '* / % işlemleri + ve - işlemlerinden önce yapılır.';

  @override
  String get pgWhyAdd => '+ ve - işlemleri karşılaştırmalardan önce yapılır.';

  @override
  String get pgWhyCompare =>
      '< > <= >= karşılaştırmaları == ve != işlemlerinden önce yapılır.';

  @override
  String get pgWhyLeft => 'Aynı seviyedeki işlemler soldan sağa yapılır.';

  @override
  String get pgStructTitle => 'Yapı düzeni';

  @override
  String get pgStructHint =>
      'Alanların sırasını değiştir: boşluk nasıl değişiyor?';

  @override
  String pgStructSize(String name, int size) {
    return 'sizeof(struct $name) = $size bayt';
  }

  @override
  String pgStructPadding(int n) {
    return '$n bayt boşluk (padding)';
  }

  @override
  String get pgStructPaddingLabel => 'boşluk';

  @override
  String pgStructReal(int size) {
    return 'Gerçek derleyici de aynı düzeni verdi: sizeof = $size.';
  }

  @override
  String get pgStructRealDiff => 'Gerçek derleyici farklı bir düzen verdi.';

  @override
  String pgMoveUp(String name) {
    return '$name alanını yukarı taşı';
  }

  @override
  String pgMoveDown(String name) {
    return '$name alanını aşağı taşı';
  }

  @override
  String pgStructByte(int offset, String owner) {
    return 'bayt $offset: $owner';
  }

  @override
  String get traceFiles => 'Dosyalar';

  @override
  String get traceFileEmpty => '(boş)';

  @override
  String get parsonsTitle => 'Satırları sırala';

  @override
  String get parsonsIntro =>
      'Satırları sürükleyerek ya da oklarla doğru sıraya koy.';

  @override
  String get parsonsIntroAside => 'Programa ait olmayan satırları kenara koy.';

  @override
  String get parsonsIntroIndent => 'İç içe bloklar için girintiyi de ayarla.';

  @override
  String get parsonsKeys =>
      'Klavye: Boşluk ile bir satırı al, ↑ ↓ ile taşı, tekrar Boşluk ile bırak.';

  @override
  String get parsonsAside => 'Kenara konanlar';

  @override
  String get parsonsCheck => 'Sırayı kontrol et';

  @override
  String get parsonsRight => 'Doğru sıra! İstersen çalıştırıp çıktısına bak.';

  @override
  String get parsonsMissing => 'Bir satır eksik: kenara koyduklarına bak.';

  @override
  String parsonsExtra(String line) {
    return '$line bu programa ait değil.';
  }

  @override
  String parsonsBefore(String a, String b) {
    return '$a satırı, $b satırından önce gelmeli.';
  }

  @override
  String parsonsIndentWrong(String line) {
    return '$line satırının girintisi yanlış.';
  }

  @override
  String get parsonsUp => 'Yukarı taşı';

  @override
  String get parsonsDown => 'Aşağı taşı';

  @override
  String get parsonsIndentIn => 'İçeri al';

  @override
  String get parsonsIndentOut => 'Dışarı al';

  @override
  String get parsonsSetAside => 'Kenara koy';

  @override
  String get parsonsPutBack => 'Programa geri ekle';

  @override
  String parsonsRow(int n, String line) {
    return '$n. satır: $line';
  }

  @override
  String parsonsRowIndent(int n) {
    return 'girinti $n';
  }

  @override
  String get parsonsPicked => 'alındı, oklarla taşı';

  @override
  String get lessonTaskParsons => 'Satırları sırala';

  @override
  String get parsonsKeysIndent => '← → girintiyi değiştirir.';

  @override
  String get reviewTitle => 'Tekrar';

  @override
  String get reviewSubtitle =>
      'Bitirdiğin derslerden birkaç kısa soru. Atlamak her zaman serbest.';

  @override
  String reviewReady(int n) {
    return '$n kart tekrar için hazır';
  }

  @override
  String get reviewStart => 'Tekrar et';

  @override
  String reviewFrom(String topic, String card) {
    return '$topic · $card';
  }

  @override
  String get reviewSkip => 'Atla';

  @override
  String get reviewDone =>
      'Bugünlük bu kadar. Bu kartlar birkaç gün sonra yeniden gelecek.';

  @override
  String get reviewNothing =>
      'Şu an tekrar edilecek kart yok. Bir dersi bitirdiğinde soruları burada yeniden görürsün.';

  @override
  String get setReviewDeck => 'Tekrar kartları';

  @override
  String get setReviewDeckDesc =>
      'Bitirdiğin derslerden soruları birkaç gün sonra panoda yeniden göster.';

  @override
  String get errorHelpTitle => 'Ne olmuş olabilir?';

  @override
  String get errorHelpWarningTitle =>
      'Program çalıştı, ama derleyici bir şey fark etti';

  @override
  String errorHelpLine(int line) {
    return 'Satır $line';
  }

  @override
  String errorHelpOpenCard(String title) {
    return 'Konuyu aç: $title';
  }

  @override
  String get errorHelpRawWarnings => 'Derleyici uyarıları';

  @override
  String get mistakesTitle => 'Hata defteri';

  @override
  String get mistakesSubtitle =>
      'Zorlandığın yerler burada toplanır; konuyu açıp yeniden bakabilirsin. Bu defteri yalnızca sen görürsün.';

  @override
  String get mistakesCodeSection => 'Kodunda karşılaştıkların';

  @override
  String get mistakesQuestionsSection => 'Zorlandığın sorular';

  @override
  String get mistakesEmpty =>
      'Defterin şimdilik boş. Bir soruda zorlandığında ya da kodun derlenmediğinde burada not alınır.';

  @override
  String get mistakesOff =>
      'Hata defteri kapalı, yeni bir şey not edilmiyor. Ayarlar\'daki \"Hata defteri\" ile açabilirsin.';

  @override
  String get mistakesGotIt => 'Anladım';

  @override
  String get mistakesClear => 'Defteri temizle';

  @override
  String get mistakesClearConfirm =>
      'Defterdeki her şey silinsin mi? Bu geri alınamaz.';

  @override
  String get mistakesClearYes => 'Temizle';

  @override
  String get mistakesInDeck => 'Tekrar kartlarında';

  @override
  String mistakesSeen(String date) {
    return 'Son: $date';
  }

  @override
  String get mistakesTypeQuiz => 'Soru';

  @override
  String get mistakesTypePredict => 'Tahmin';

  @override
  String get mistakesTypeFillGap => 'Boşluk doldurma';

  @override
  String get mistakesTypeSpotBug => 'Hatayı bul';

  @override
  String get mistakesTypeChallenge => 'Kendin dene';

  @override
  String get mistakesLink => 'Hata defterim';

  @override
  String get setMistakeNotebook => 'Hata defteri';

  @override
  String get setMistakeNotebookDesc =>
      'Yanlış ilk cevaplarını, zorlandığın görevleri ve kodundaki derleyici hatalarını yalnızca senin görebileceğin bir deftere not et. Sık karşılaşılanlar tekrar kartlarına eklenir.';

  @override
  String get insightsAskTitle => 'Dersleri birlikte iyileştirelim mi?';

  @override
  String get insightsAskBody =>
      'Hangi kartların kafa karıştırdığını bulmak için, kartlarda ne olduğunu isimsiz olarak sayabilir miyiz? Sadece sayılar gider: bir kartın kaç kez açıldığı, ilk cevabın doğru mu yanlış mı olduğu, atlandığı, \"Farklı anlat\" ya da ipucu istendiği ve kartta yaklaşık ne kadar kalındığı.';

  @override
  String get insightsAskWhat =>
      'Adın, e-postan, cevapların, kodun ve kim olduğun gönderilmez. Kararını Ayarlar\'da her zaman değiştirebilirsin.';

  @override
  String get insightsAskYes => 'Evet, paylaş';

  @override
  String get insightsAskNo => 'Paylaşma';

  @override
  String get setShareInsights => 'Ders kartları için isimsiz sayılar';

  @override
  String get setShareInsightsDesc =>
      'Kartların ne kadar açıldığını, ilk cevabın doğru mu yanlış mı olduğunu ve atlanıp atlanmadığını isimsiz olarak say. Kim olduğun, cevapların ya da kodun gönderilmez.';

  @override
  String get insightsChoiceYes => 'Paylaş';

  @override
  String get insightsChoiceNo => 'Paylaşma';

  @override
  String get insightsChoiceAsk => 'Sonra sor';

  @override
  String get privacyTitle => 'Aydınlatma metni';

  @override
  String privacyUpdated(String date) {
    return 'Son güncelleme: $date';
  }

  @override
  String get privacyRead => 'Aydınlatma metnini oku';

  @override
  String get privacyBeforeSignUp =>
      'Kayıt olmadan önce: verilerin nasıl işlenir?';

  @override
  String get practiceOneMore => 'Bir tane daha';

  @override
  String practiceVariant(int n, int total) {
    return 'Benzer bir alıştırma · $n/$total';
  }

  @override
  String get runTimeout => 'Zaman aşımı (10s)';

  @override
  String get runOutputTooLong => 'Çıktı çok uzun (1 MB sınırı)';

  @override
  String get traceCantCompile =>
      'Kod derlenmiyor, bu yüzden adım adım izlenemiyor. Önce Çalıştır\'a bas ve hatayı bul.';

  @override
  String traceNotSupported(String what, int line) {
    return 'Adım adım izleme $line. satırdaki `$what` kısmını henüz desteklemiyor. Programı Çalıştır ile yine çalıştırabilirsin.';
  }

  @override
  String traceStopped(String why) {
    return 'Program burada durdu: $why';
  }

  @override
  String traceWhyUninitialized(String name) {
    return '`$name` henüz bir değer almadan kullanıldı.';
  }

  @override
  String traceWhyOutOfBounds(String name) {
    return '`$name` dizisinin dışına çıkıldı.';
  }

  @override
  String get traceWhyAfterFree => '`free` ile geri verilmiş bellek kullanıldı.';

  @override
  String traceWhyGone(String name) {
    return '`$name` artık yok: ait olduğu blok ya da fonksiyon bitti.';
  }

  @override
  String get traceWhyNull =>
      'NULL bir işaretçi kullanıldı; hiçbir yeri göstermiyor.';

  @override
  String get traceWhyDivZero => 'Sıfıra bölme.';

  @override
  String get traceWhyTooDeep =>
      'Çok fazla iç içe fonksiyon çağrısı var; özyineleme hiç durmuyor olabilir.';

  @override
  String traceWhyNoReturn(String name) {
    return '`$name` bir değer döndürmeden bitti.';
  }

  @override
  String traceWhyNoTerminator(String name) {
    return '`$name` içindeki metnin sonunda `\\0` yok.';
  }

  @override
  String traceWhyOther(String detail) {
    return 'C\'nin izin vermediği bir şey oldu ($detail).';
  }

  @override
  String get traceStepLimit =>
      'İzleme çok uzun sürdü ve burada durdu; program bitmeyen bir döngüde olabilir.';

  @override
  String get traceNeedsInput =>
      'Program klavyeden daha fazla girdi istedi. İzleme, son çalıştırmada terminale yazdıklarını kullanır: önce Çalıştır\'a bas ve girdileri yaz.';

  @override
  String get traceNothing => 'Bu programda izlenecek bir adım yok.';

  @override
  String traceUsesInput(String input) {
    return 'Girdi olarak son çalıştırmada yazdıkların kullanılıyor: $input';
  }

  @override
  String get classesTitle => 'Sınıflar';

  @override
  String get classesSubtitle =>
      'Öğretmeninin verdiği kodla bir sınıfa katıl ve ödevlerini burada gör.';

  @override
  String get classesLink => 'Sınıflarım';

  @override
  String get classesJoinTitle => 'Sınıfa katıl';

  @override
  String get classesJoinHint => 'Sınıf kodu (ör. K7M2QX)';

  @override
  String get classesJoin => 'Katıl';

  @override
  String classesJoinedNow(String name) {
    return 'Sınıfa katıldın: $name';
  }

  @override
  String get classesNone =>
      'Henüz bir sınıfta değilsin. Öğretmenin sana bir kod verdiyse yukarıya yaz.';

  @override
  String classesTeacher(String name) {
    return 'Öğretmen: $name';
  }

  @override
  String get classesAssignments => 'Ödevler';

  @override
  String get classesNoAssignments => 'Henüz ödev yok.';

  @override
  String get classesDone => 'Bitti';

  @override
  String get classesLeave => 'Sınıftan ayrıl';

  @override
  String classesLeaveConfirm(String name) {
    return 'Bu sınıftan ayrılmak istiyor musun? ($name) Öğretmenin artık ilerlemeni göremez.';
  }

  @override
  String get classesLeaveYes => 'Ayrıl';

  @override
  String get classesWhatTeacherSees =>
      'Öğretmenin adını, hangi ödevleri bitirdiğini ve derslerde hangi karta kadar geldiğini görür. Puanını, cevaplarını ve Hata defterini görmez. Sınıf arkadaşların adını görmez.';

  @override
  String get classesTeaching => 'Öğrettiğin sınıflar';

  @override
  String get classesCreateHint => 'Yeni sınıfın adı (ör. 9-A)';

  @override
  String get classesCreate => 'Sınıf oluştur';

  @override
  String classesCode(String code) {
    return 'Kod: $code';
  }

  @override
  String classesCounts(int members, int assignments) {
    return 'Öğrenci: $members · Ödev: $assignments';
  }

  @override
  String classShareCode(String code) {
    return 'Öğrencilerine bu kodu ver: $code';
  }

  @override
  String get classCopy => 'Kodu kopyala';

  @override
  String get classCopied => 'Kod kopyalandı.';

  @override
  String get classEditAssignments => 'Ödevleri düzenle';

  @override
  String get classSave => 'Kaydet';

  @override
  String get classSaved => 'Ödevler kaydedildi.';

  @override
  String get classLessons => 'Dersler';

  @override
  String get classProblems => 'Problemler';

  @override
  String get classStudents => 'Öğrenciler';

  @override
  String get classNoStudents =>
      'Henüz katılan yok. Kodu öğrencilerinle paylaş.';

  @override
  String get classUnnamed => '(adsız)';

  @override
  String get classRemove => 'Sınıftan çıkar';

  @override
  String classRemoveConfirm(String name) {
    return 'Bu öğrenci sınıftan çıkarılsın mı? ($name)';
  }

  @override
  String get classRemoveYes => 'Çıkar';

  @override
  String get classHowFar => 'Derslerde nereye kadar geldiler';

  @override
  String classCardReached(int card, int n, int total) {
    return 'Kart $card: $n/$total';
  }

  @override
  String classFinished(int n, int total) {
    return 'Bitiren: $n/$total';
  }

  @override
  String classProblemStats(int done, int started, int total) {
    return 'Bitiren $done · üzerinde çalışan $started · toplam $total';
  }

  @override
  String get classNothingAssigned =>
      'Henüz ödev vermedin. \"Ödevleri düzenle\" ile ders ve problem seç.';

  @override
  String get classDelete => 'Sınıfı sil';

  @override
  String get classDeleteConfirm =>
      'Sınıf silinsin mi? Öğrenciler sınıftan çıkar; ilerlemeleri kendi hesaplarında kalır.';

  @override
  String get classDeleteYes => 'Sil';

  @override
  String get classErrBadCode => 'Bu kodla bir sınıf bulunamadı.';

  @override
  String get classErrNotTeacher =>
      'Sınıf açmak için öğretmen hesabı gerekiyor.';

  @override
  String get classErrOwn => 'Kendi sınıfına öğrenci olarak katılamazsın.';

  @override
  String get classErrFull => 'Bu sınıf dolu.';

  @override
  String get classErrTooManyJoined => 'En fazla 10 sınıfta olabilirsin.';

  @override
  String get classErrTooManyClasses => 'En fazla 20 sınıf açabilirsin.';

  @override
  String get classErrBadName => 'Sınıfa 1–60 karakterlik bir ad ver.';

  @override
  String get classErrTooMany => 'Biraz bekleyip tekrar dene.';

  @override
  String get classErrGeneric => 'Bir şeyler ters gitti. Tekrar dene.';
}
