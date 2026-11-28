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

  @override
  String get backToDashboard => 'Zurück zum Dashboard';

  @override
  String get backToDashboardHint =>
      'Zurück zu deinen Aufgaben und deinem Fortschritt';

  @override
  String get readAloudStop => 'Vorlesen stoppen';

  @override
  String get readAloud => 'Vorlesen';

  @override
  String get close => 'Schließen';

  @override
  String get pageDashboard => 'Dashboard';

  @override
  String get pageDashboardHint => 'Startseite';

  @override
  String get pageProfile => 'Profil';

  @override
  String get pageProfileHint => 'Statistiken und Fortschritt';

  @override
  String get pageAccessibility => 'Barrierefreiheit';

  @override
  String get pageAccessibilityHint =>
      'Ruhemodus, Fokusmodus, Schriftgröße und weitere Einstellungen';

  @override
  String get paletteSearchHint => 'Themen, Aufgaben oder Seiten suchen…';

  @override
  String get paletteNoResults => 'Keine Ergebnisse.';

  @override
  String get paletteKeyMove => 'bewegen';

  @override
  String get paletteKeyOpen => 'öffnen';

  @override
  String paletteResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse',
      one: '1 Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get kindPage => 'Seite';

  @override
  String get kindTopic => 'Thema';

  @override
  String get kindProblem => 'Aufgabe';

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyMedium => 'Mittel';

  @override
  String get difficultyHard => 'Schwer';

  @override
  String get presetCalmTitle => 'Ruhemodus';

  @override
  String get presetCalmDescription =>
      'Keine Bewegung, kein Video, kein Leuchten. Eine schlichte ✓-Meldung bei richtiger Antwort.';

  @override
  String get presetFocusTitle => 'Fokusmodus';

  @override
  String get presetFocusDescription =>
      'Ein schlichter Editor, eine Startseite mit nur einer Karte und eine Markierung deiner aktuellen Zeile.';

  @override
  String get presetStepsTitle => 'Schritt für Schritt';

  @override
  String get presetStepsDescription =>
      'Aufgaben werden in kleine Schritte geteilt, Tipps kommen einzeln, und Koda antwortet kurz und klar.';

  @override
  String get choiceOn => 'An';

  @override
  String get choiceOff => 'Aus';

  @override
  String get setGroupLook => 'Darstellung und Bewegung';

  @override
  String get setTheme => 'Design';

  @override
  String get setThemeDesc =>
      'Ein dunkles Design schont lichtempfindliche Augen. „System“ folgt der Hell/Dunkel-Einstellung deines Geräts.';

  @override
  String get choiceSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get setTextSize => 'Schriftgröße';

  @override
  String get setTextSizeDesc => 'Vergrößert die Schrift auf allen Seiten.';

  @override
  String get choiceNormal => 'Normal';

  @override
  String get textLarge => 'Groß';

  @override
  String get textXLarge => 'Sehr groß';

  @override
  String get setReduceMotion => 'Bewegung reduzieren';

  @override
  String get setReduceMotionDesc =>
      'Seitenübergänge, gleitende Karten, Videos und Konfetti stoppen. „System“ folgt der Einstellung deines Geräts.';

  @override
  String get setCalmVisuals => 'Ruhige Darstellung';

  @override
  String get setCalmVisualsDesc =>
      'Kein Hintergrundvideo, kein Leuchten, sanftere Farben.';

  @override
  String get setCelebration => 'Feier bei richtiger Antwort';

  @override
  String get setCelebrationDesc =>
      'Konfetti, eine schlichte ✓-Meldung oder nichts.';

  @override
  String get celebrationConfetti => 'Konfetti';

  @override
  String get choicePlain => 'Schlicht';

  @override
  String get setLineSpacing => 'Zeilenabstand';

  @override
  String get setLineSpacingDesc =>
      'Mehr Abstand zwischen den Zeilen, damit das Lesen leichter fällt.';

  @override
  String get spacingRelaxed => 'Weit';

  @override
  String get setReadingFont => 'Lesefreundliche Schrift';

  @override
  String get setReadingFontDesc =>
      'Lexend: eine Schrift für flüssiges Lesen, deren Buchstaben leichter zu unterscheiden sind.';

  @override
  String get setGroupFocus => 'Fokus';

  @override
  String get setEditorFocus => 'Schlichter Editor';

  @override
  String get setEditorFocusDesc =>
      'Der Editor öffnet sich ohne Koda-Bereich: Nur Aufgabe, Code und Terminal sind zu sehen. Koda ist oben einen Klick entfernt.';

  @override
  String get setSimpleDashboard => 'Startseite mit einer Karte';

  @override
  String get setSimpleDashboardDesc =>
      'Die Startseite zeigt nur deine nächste Aufgabe auf einer großen Karte. Die ganze Liste ist einen Klick entfernt.';

  @override
  String get setLineHighlight => 'Aktuelle Zeile hervorheben';

  @override
  String get setLineHighlightDesc =>
      'Die Zeile mit dem Cursor wird leicht eingefärbt, damit du deine Stelle nicht verlierst.';

  @override
  String get setTaskCardOpen => 'Aufgabenkarte offen starten';

  @override
  String get setTaskCardOpenDesc =>
      'Aufgabe und erwartete Ausgabe stehen offen oben im Editor.';

  @override
  String get setFocusTimer => 'Fokus-Timer';

  @override
  String get setFocusTimerDesc =>
      'Fügt der oberen Leiste des Editors einen ruhigen Timer hinzu. Du startest ihn; er zählt Minute für Minute und schlägt dir in der Pause vor aufzustehen. Anhalten hat keine Nachteile.';

  @override
  String get timer15 => '15 / 5 Min.';

  @override
  String get timer25 => '25 / 5 Min.';

  @override
  String get setMovementReminder => 'Erinnerung an Bewegungspausen';

  @override
  String get setMovementReminderDesc =>
      'Schlägt nach 40 Minuten Programmieren ohne Unterbrechung eine kurze Pause vor. Eine Pause von 5 Minuten setzt sie zurück.';

  @override
  String get setGroupKoda => 'Koda und Tipps';

  @override
  String get setKodaTone => 'Kodas Ton';

  @override
  String get setKodaToneDesc =>
      'Schlicht: kurze, wörtliche, konkrete Sätze; keine Emojis, Redewendungen oder übertriebenes Lob. Warm: eine ermutigende Lehrkraft.';

  @override
  String get toneWarm => 'Warm';

  @override
  String get tonePlain => 'Schlicht';

  @override
  String get setKodaLength => 'Antwortlänge';

  @override
  String get setKodaLengthDesc => 'Kurz: höchstens 2–3 Sätze.';

  @override
  String get lengthShort => 'Kurz';

  @override
  String get setProgressiveHints => 'Tipps einzeln';

  @override
  String get setProgressiveHintsDesc =>
      'Erst ein Anstoß, dann die Zeile, dann was falsch ist. Den Code verrät es nie; den nächsten Tipp holst du dir selbst.';

  @override
  String get setStepChecklists => 'Aufgaben Schritt für Schritt';

  @override
  String get setStepChecklistsDesc =>
      'Die Aufgabenkarte teilt die Aufgabe in 3–5 kleine Schritte; der Fortschrittsbalken füllt sich beim Abhaken. Koda konzentriert sich auf deinen nächsten Schritt.';

  @override
  String get setShowToasts => 'Hinweismeldungen';

  @override
  String get setShowToastsDesc =>
      'Zum Beispiel der Hinweis „Letzte Sitzung“. Fehlermeldungen werden immer angezeigt.';

  @override
  String get setRotateTips => 'Tippkarte automatisch wechseln';

  @override
  String get setRotateTipsDesc =>
      'Wenn aus, wechselt der Tipp nur, wenn du es willst.';

  @override
  String get setGroupPressure => 'Weniger Druck';

  @override
  String get setShowStreak => 'Tagesserie anzeigen';

  @override
  String get setShowStreakDesc =>
      'Wenn aus, sind Serienzähler und Tagespunkte ausgeblendet.';

  @override
  String get setRestDays => 'Ruhetag';

  @override
  String get setRestDaysDesc =>
      'Ein freier Tag pro Woche unterbricht deine Serie nicht. Dieser Tag erscheint in der Wochenzeile mit einem Mond.';

  @override
  String get setShowLeaderboard => 'Bestenliste anzeigen';

  @override
  String get setShowLeaderboardDesc =>
      'Wenn aus, ist die Karte mit der Bestenliste ausgeblendet.';

  @override
  String get setHideMe => 'Mich nicht in der Bestenliste zeigen';

  @override
  String get setHideMeDesc =>
      'Niemand sieht deinen Namen in der Bestenliste; die Liste geht mit den Nächsten weiter.';

  @override
  String get setGroupReading => 'Lesen';

  @override
  String get setReadAloud => 'Vorlesen';

  @override
  String get setReadAloudDesc =>
      'Fügt neben der Aufgabe und Kodas Antworten einen Lautsprecher-Knopf hinzu. Die Stimme deines Browsers liest in deiner Sprache vor; der Text verlässt dein Gerät nicht. Hat dein Gerät keine Stimme für die Sprache, erscheint der Knopf nicht.';

  @override
  String get setBannerSubtitle =>
      'Passe KodLearn an dich an. Änderungen gelten sofort.';

  @override
  String get setResetDefaults => 'Standard wiederherstellen';

  @override
  String get setActiveModes => 'Aktive Modi';

  @override
  String get none => 'Keine';

  @override
  String get setChangedCount => 'Geänderte Einstellungen';

  @override
  String get setDefault => 'Standard';

  @override
  String get setSettings => 'Einstellungen';

  @override
  String get setSettingsHint =>
      'Fertige Modi und alle Einstellungen zur Barrierefreiheit';

  @override
  String get setResetBody =>
      'Alle deine Einstellungen zur Barrierefreiheit werden zurückgesetzt.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get setReset => 'Zurücksetzen';

  @override
  String get setPresets => 'Fertige Modi';

  @override
  String get setPresetsDesc =>
      'Ein Modus schaltet mehrere Einstellungen auf einmal ein. Kombiniere so viele Modi, wie du willst, und passe dann jede Einstellung einzeln an.';

  @override
  String get presetBadgeOn => 'AN';

  @override
  String get presetBadge => 'MODUS';

  @override
  String setGroupChanged(int count) {
    return '$count geändert';
  }

  @override
  String get comingSoon => 'Bald verfügbar';

  @override
  String get setChangedTitle => 'Geänderte Einstellungen';

  @override
  String get setAllDefault => 'Alle Einstellungen sind auf Standard.';

  @override
  String get ready => 'Fertig';

  @override
  String setComingSoonDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einstellungen mit „Bald verfügbar“ sind noch nicht fertig',
      one: '1 Einstellung mit „Bald verfügbar“ ist noch nicht fertig',
    );
    return '$_temp0. Wählst du einen Modus, werden sie mitgespeichert und funktionieren, sobald sie fertig sind.';
  }

  @override
  String get setShortcut => 'Tastenkürzel';

  @override
  String get setShortcutDesc =>
      'Um von jeder Seite hierher zu gelangen, drücke das Tastenkürzel und tippe „Barrierefreiheit“.';

  @override
  String get authFillAll => 'Bitte fülle alle Felder aus.';

  @override
  String get authEmailPasswordEmpty =>
      'E-Mail und Passwort dürfen nicht leer sein.';

  @override
  String get errorGeneric => 'Etwas ist schiefgelaufen.';

  @override
  String get authEnterEmail => 'Gib eine E-Mail-Adresse ein.';

  @override
  String get authInvalidEmail => 'Ungültige E-Mail-Adresse.';

  @override
  String get authTooMany =>
      'Zu viele Versuche. Versuche es in ein paar Minuten erneut.';

  @override
  String get errorConnection => 'Verbindungsfehler.';

  @override
  String get authRegisterTitle => 'Mach mit';

  @override
  String get authLoginTitle => 'Willkommen zurück';

  @override
  String get authRegisterSubtitle => 'Erstelle ein neues KodLearn-Konto';

  @override
  String get authLoginSubtitle => 'Bei KodLearn anmelden';

  @override
  String get authFirstName => 'Vorname';

  @override
  String get authLastName => 'Nachname';

  @override
  String get authEmail => 'E-Mail';

  @override
  String get authPassword => 'Passwort';

  @override
  String get authForgotLink => 'Passwort vergessen?';

  @override
  String get authRegister => 'Registrieren';

  @override
  String get authLogin => 'Anmelden';

  @override
  String get authHaveAccount => 'Schon ein Konto? ';

  @override
  String get authNoAccount => 'Noch kein Konto? ';

  @override
  String get authForgotTitle => 'Passwort vergessen?';

  @override
  String get authForgotBody =>
      'Gib die E-Mail-Adresse deines Kontos ein; wir schicken den Link zum Zurücksetzen dorthin.';

  @override
  String get authSendLink => 'Link senden';

  @override
  String get authRemembered => 'Doch wieder eingefallen? ';

  @override
  String get authSentTitle => 'Link gesendet';

  @override
  String get authBackToLogin => 'Zurück zur Anmeldung';

  @override
  String get heroBadge => 'Mit C von null bis fortgeschritten';

  @override
  String get heroSubtitle =>
      'Aufgaben Schritt für Schritt, sofortiges Feedback und eine Reise, die mit dir wächst.';

  @override
  String get back => 'Zurück';

  @override
  String get authShowPassword => 'Passwort anzeigen';

  @override
  String get authHidePassword => 'Passwort verbergen';

  @override
  String get verifyNotYet =>
      'Das sieht noch nicht bestätigt aus — klicke bitte auf den Link in der E-Mail.';

  @override
  String get verifyResent => 'Bestätigungs-E-Mail erneut gesendet.';

  @override
  String get verifyTitle => 'Bestätige deine E-Mail';

  @override
  String get verifySentTo => 'Wir haben den Bestätigungslink gesendet an:';

  @override
  String get verifyChecking => 'Wird geprüft…';

  @override
  String get verifyDone => 'Bestätigt, jetzt prüfen';

  @override
  String get verifyResend => 'Erneut senden';

  @override
  String get signOut => 'Abmelden';

  @override
  String get tourLabel => 'Einführung';

  @override
  String tourStepOf(int step, int total) {
    return '$step / $total';
  }

  @override
  String get tourSkipForNow => 'Jetzt überspringen';

  @override
  String get tourSkip => 'Überspringen';

  @override
  String get tourStart => 'Los geht\'s';

  @override
  String get tourNext => 'Weiter';

  @override
  String get authSentBefore =>
      'Wir haben den Link zum Zurücksetzen des Passworts an ';

  @override
  String get authSentYourEmail => 'deine E-Mail-Adresse';

  @override
  String get authSentAfter =>
      ' gesendet. Schau in dein Postfach, um ein neues Passwort festzulegen.';

  @override
  String get heroLine1 => 'Entdecke die Welt\ndes Programmierens,\n';

  @override
  String get heroLine2 => 'gestalte deine Zukunft.';

  @override
  String get verifyHowTo =>
      'Klicke auf den Link in der E-Mail und dann auf „Bestätigt“ — sobald wir die Bestätigung erkennen, geht es automatisch weiter.';

  @override
  String get tourTopicsTitle => 'Themen entdecken';

  @override
  String get tourTopicsBody =>
      'Öffne Kapitel über das Menü „C-Programmierung“ links und gehe zur Theorieseite jedes Themas.';

  @override
  String get tourTopicsHighlight => 'Entdecke Themen über dieses Menü';

  @override
  String get tourProblemsTitle => 'Aufgaben lösen';

  @override
  String get tourProblemsBody =>
      'Öffne eine Aufgabe aus der Liste in der Mitte und schreibe deinen C-Code im Editor. Jede richtige Antwort bringt Punkte.';

  @override
  String get tourProblemsHighlight => 'Löse Aufgaben hier';

  @override
  String get tourKodaTitle => 'Frag Koda';

  @override
  String get tourKodaBody =>
      'Wenn du im Editor nicht weiterkommst, frag den Assistenten Koda rechts oder hol dir mit „Tipp holen“ einen Tipp zu einer Zeile.';

  @override
  String get tourKodaHighlight => 'Stell Koda eine Frage';

  @override
  String get tourStreakTitle => 'Halte deine Serie';

  @override
  String get tourStreakBody =>
      'Deine Tagesserie wächst mit jedem Tag, an dem du vorbeischaust. Die Flamme rechts zeigt, wie viele Tage in Folge du geübt hast.';

  @override
  String get tourStreakHighlight => 'Deine Serie wächst mit dir';

  @override
  String get tourModesTitle => 'Wie arbeitest du am liebsten?';

  @override
  String get tourModesBody =>
      'Wenn du magst, wähle einen oder mehrere Modi; sie gelten sofort. Sie sind keine Diagnose und kein Etikett, sie ändern nur, wie KodLearn aussieht und sich verhält. Du kannst sie jederzeit auf der Seite Barrierefreiheit ändern.';

  @override
  String get tourModesHighlight => 'Die Auswahl ist völlig freiwillig';

  @override
  String get levelBeginner => 'Anfänger';

  @override
  String get levelIntermediate => 'Mittelstufe';

  @override
  String get levelAdvanced => 'Fortgeschritten';

  @override
  String pointsShort(int score) {
    return '$score P.';
  }

  @override
  String get courseTitle => 'C-Programmierung';

  @override
  String get filters => 'Filter';

  @override
  String get filterCompleted => 'Erledigt';

  @override
  String get filterLocked => 'Gesperrt';

  @override
  String get currentLevel => 'Aktuelles Level';

  @override
  String get completedCount => 'Erledigt';

  @override
  String get showAllProblems => 'Alle Aufgaben zeigen';

  @override
  String get backToNextStep => 'Zurück zum nächsten Schritt';

  @override
  String get problems => 'Aufgaben';

  @override
  String get noProblemsInChapter => 'In diesem Kapitel gibt es keine Aufgaben.';

  @override
  String streakTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '🔥 $days Tage in Folge',
      one: '🔥 1 Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String get restDay => 'Ruhetag';

  @override
  String get restDayYesterday =>
      'Gestern war Ruhetag; deine Serie bleibt erhalten.';

  @override
  String get kodaTipTitle => 'Tipp von Koda';

  @override
  String get nextTip => 'Nächster Tipp';

  @override
  String get quickReference => 'Kurzübersicht';

  @override
  String get leaderboard => 'Bestenliste';

  @override
  String get noDataYet => 'Noch keine Daten.';

  @override
  String get hiddenFromRanking => 'Du erscheinst nicht in der Bestenliste.';

  @override
  String get lockedChapter => 'Gesperrtes Kapitel';

  @override
  String get quickTip1 =>
      'In C sind Zeiger die Grundlage der Speicherverwaltung. Sie enthalten die Adresse von Daten.';

  @override
  String get quickTip2 =>
      'Denk bei `scanf` daran, die Adresse der Variable (&) zu übergeben.';

  @override
  String get quickTip3 => 'Gib Speicher aus `malloc` immer mit `free` zurück.';

  @override
  String get quickTip4 =>
      'Der Name eines Arrays verhält sich wie ein Zeiger auf sein erstes Element.';

  @override
  String get quickTip5 =>
      'Strings enden mit dem Zeichen \'\\0\' (Nullterminator).';

  @override
  String get quickTip6 =>
      'Übergib einer Funktion einen Zeiger, um die Variable direkt zu ändern.';

  @override
  String get quickTip7 =>
      'Mit `const` machst du den Wert, auf den ein Zeiger zeigt, schreibgeschützt.';

  @override
  String get quickTip8 =>
      'Ein falscher Formatplatzhalter in `printf` (z. B. %f statt %d) ist undefiniertes Verhalten.';

  @override
  String get quickTip9 =>
      'Beende in `switch-case` jeden Fall mit `break`, sonst fällt er durch.';

  @override
  String get quickTip10 =>
      'Structs fassen zusammengehörige Daten unter einem Typ zusammen.';

  @override
  String get weekdayLetters => 'M,D,M,D,F,S,S';

  @override
  String get topicExplanationSoon =>
      'Eine ausführliche Erklärung dieses Themas kommt bald hierher. Die Grundideen, die Syntax und die Verwendung in C werden Schritt für Schritt erklärt.';

  @override
  String get topicWalkthroughSoon =>
      'Hier kommt bald eine bebilderte Schritt-für-Schritt-Erklärung hin. Bis dahin ist das ein Platzhalter.';

  @override
  String get topicCodeSoon => 'Hier kommt bald ein Codebeispiel hin.';

  @override
  String get topicExplanation => 'Erklärung';

  @override
  String get topicExampleCode => 'Codebeispiel';

  @override
  String get topicWalkthrough => 'Ausführliche Erklärung';

  @override
  String get topicId => 'Themen-ID';

  @override
  String get topicPracticeTitle => 'Bereit zum Üben?';

  @override
  String get topicPracticeBody =>
      'Festige dieses Thema mit den Aufgaben im Dashboard.';

  @override
  String get topicNotFound => 'Thema nicht gefunden';

  @override
  String topicNotFoundBody(String id) {
    return 'Es gibt kein Thema mit dieser ID: „$id“.';
  }

  @override
  String get profileNoAccess => 'Keine Berechtigung, die Profildaten zu lesen.';

  @override
  String get profileLoadFailed =>
      'Das Profil konnte nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get profileEdit => 'Profil bearbeiten';

  @override
  String get profileDeleteMine => 'Mein Konto löschen';

  @override
  String get save => 'Speichern';

  @override
  String get profileDeleteTitle => 'Konto löschen';

  @override
  String get profileDeleteBody =>
      'Möchtest du dein Konto wirklich löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get profileDeleteConfirm => 'Ja, löschen';

  @override
  String get profileDeleteFailed =>
      'Das Konto konnte nicht gelöscht werden. Melde dich ab und wieder an und versuche es dann erneut.';

  @override
  String problemsDoneOf(int done, int total) {
    return '$done / $total Aufgaben';
  }

  @override
  String get chapterDone => '✓ Fertig';

  @override
  String get overallProgress => 'Gesamtfortschritt';

  @override
  String overallProgressLabel(int percent) {
    return 'Gesamtfortschritt $percent Prozent';
  }

  @override
  String get difficultySplit => 'Nach Schwierigkeit';

  @override
  String difficultyDoneLabel(String difficulty, int done, int total) {
    return '$difficulty: $done von $total erledigt';
  }

  @override
  String get recentlyCompleted => 'Zuletzt erledigt';

  @override
  String get noCompletedYet => 'Noch keine Aufgaben erledigt.';

  @override
  String get myProfile => 'Mein Profil';

  @override
  String get totalScore => 'Gesamtpunkte';

  @override
  String get dailyStreak => 'Tagesserie';

  @override
  String daysCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get progress => 'Fortschritt';

  @override
  String get progressHint => 'Deine Aktivität und dein Fortschritt pro Kapitel';

  @override
  String get chapterProgress => 'Kapitelfortschritt';

  @override
  String get activity => 'Aktivität';

  @override
  String activityLastYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Letzte 12 Monate · $count Aktivitäten',
      one: 'Letzte 12 Monate · 1 Aktivität',
    );
    return '$_temp0';
  }

  @override
  String activityOnDay(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date • $count Aktivitäten',
      one: '$date • 1 Aktivität',
    );
    return '$_temp0';
  }

  @override
  String get activityLess => 'Weniger';

  @override
  String get activityMore => 'Mehr';

  @override
  String get diffNoOutput => 'Dein Programm hat nichts ausgegeben.';

  @override
  String get diffSlightly =>
      'Deine Ausgabe weicht ein wenig von der erwarteten ab.';

  @override
  String diffOneLine(int line) {
    return 'Zeile $line ist anders.';
  }

  @override
  String diffManyLines(int count, int line) {
    return '$count Zeilen sind anders, die erste ist Zeile $line.';
  }

  @override
  String diffMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In deiner Ausgabe fehlen $count Zeilen.',
      one: 'In deiner Ausgabe fehlt 1 Zeile.',
    );
    return '$_temp0';
  }

  @override
  String diffExtra(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine Ausgabe hat $count Zeilen zu viel.',
      one: 'Deine Ausgabe hat 1 Zeile zu viel.',
    );
    return '$_temp0';
  }

  @override
  String get diffAlmost => 'Fast! ';

  @override
  String diffExtraAtEnd(String text) {
    return 'Am Zeilenende steht zusätzlich $text.';
  }

  @override
  String diffMissingAtEnd(String text) {
    return 'Am Zeilenende fehlt $text.';
  }

  @override
  String diffMissingSpace(int col) {
    return 'Bei Zeichen $col fehlt ein Leerzeichen.';
  }

  @override
  String diffExtraSpace(int col) {
    return 'Bei Zeichen $col steht ein Leerzeichen zu viel.';
  }

  @override
  String diffWrongChar(int col, String expected, String actual) {
    return 'Bei Zeichen $col steht $actual statt $expected.';
  }

  @override
  String get diffSpaceWord => 'ein Leerzeichen';

  @override
  String get taskLoading => 'Aufgabe wird geladen…';

  @override
  String get taskHide => 'Aufgabe ausblenden';

  @override
  String get taskShow => 'Aufgabe anzeigen';

  @override
  String get task => 'Aufgabe';

  @override
  String get hide => 'Ausblenden';

  @override
  String get show => 'Anzeigen';

  @override
  String taskReadAloud(String task, String output) {
    return '$task Erwartete Ausgabe: $output.';
  }

  @override
  String get expectedOutput => 'Erwartete Ausgabe';

  @override
  String taskShowWithSteps(String progress) {
    return 'Aufgabe anzeigen, $progress Schritte';
  }

  @override
  String get steps => 'Schritte';

  @override
  String get stepsAllDone => 'Alle Schritte erledigt';

  @override
  String stepsCount(int done, int total) {
    return '$done/$total Schritte';
  }

  @override
  String stepsProgressLabel(int done, int total) {
    return 'Schrittfortschritt: $done von $total';
  }

  @override
  String get statusIdleWithTask =>
      'Schreib deinen Code und drück auf Ausführen. Die erwartete Ausgabe steht auf der Aufgabenkarte.';

  @override
  String get statusIdle => 'Schreib deinen Code und drück auf Ausführen.';

  @override
  String get statusRunning => 'Das Programm läuft…';

  @override
  String get statusGrading => 'Deine Ausgabe wird geprüft…';

  @override
  String get statusGradeFailed =>
      'Dein Code konnte nicht geprüft werden. Führe ihn noch einmal aus.';

  @override
  String statusLookAtLine(int line) {
    return ' Schau dir Zeile $line an.';
  }

  @override
  String statusCompileError(String where) {
    return 'Der Code lässt sich noch nicht kompilieren.$where Die Meldung des Compilers steht im Terminal.';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get statusRuntimeError =>
      'Das Programm ist mit einem Fehler abgebrochen oder war nach 10 Sekunden nicht fertig. Details stehen im Terminal.';

  @override
  String get statusRan => 'Das Programm ist gelaufen.';

  @override
  String get statusNoteContains =>
      ' Die erwartete Ausgabe wurde in deiner Ausgabe gefunden.';

  @override
  String get statusNoteCase => ' Groß-/Kleinschreibung wurde ignoriert.';

  @override
  String get statusPoints => ' +10 Punkte';

  @override
  String statusSolvedFull(String points, String note) {
    return 'Glückwunsch! Du hast die Aufgabe gelöst!$points 🎉$note';
  }

  @override
  String statusSolvedQuiet(String points, String note) {
    return 'Richtig! Du hast die Aufgabe gelöst.$points$note';
  }

  @override
  String statusSolvedOff(String points, String note) {
    return 'Richtig.$points$note';
  }

  @override
  String get showDifference => 'Unterschied zeigen';

  @override
  String get compareNoExpected =>
      'Für diesen Code gibt es keine erwartete Ausgabe zum Vergleichen.';

  @override
  String get compareBeforeRun =>
      'Wenn du deinen Code ausführst, wird deine Ausgabe hier Zeile für Zeile mit der erwarteten verglichen.';

  @override
  String get compareStopped =>
      'Das Programm hat vor einer Ausgabe abgebrochen. Die Fehlermeldung steht im Tab Terminal.';

  @override
  String get compareMatches =>
      'Deine Ausgabe stimmt mit der erwarteten überein.';

  @override
  String get compareExpected => 'Erwartet';

  @override
  String get compareYours => 'Deine Ausgabe';

  @override
  String get compareExtraLine => '(Zeile zu viel)';

  @override
  String get compareMissingLine => '(fehlende Zeile)';

  @override
  String get compareEmptyLine => '(leere Zeile)';

  @override
  String get allOpenSolved => 'Du hast alle offenen Aufgaben gelöst!';

  @override
  String get allOpenSolvedBody =>
      'Neue Aufgaben werden freigeschaltet, wenn du die leichten und mittleren Aufgaben eines Kapitels erledigst. Du kannst dir die ganze Liste ansehen.';

  @override
  String get nextStepBadge => 'NÄCHSTER SCHRITT';

  @override
  String get continueAction => 'Weiter';

  @override
  String get start => 'Starten';

  @override
  String get chapterProgressShort => 'Kapitelfortschritt';

  @override
  String chapterProgressLabel(int done, int total) {
    return 'Kapitelfortschritt: $done von $total';
  }

  @override
  String get resumeTitle => 'Mach da weiter, wo du aufgehört hast';

  @override
  String get kodaShowUnread => 'Koda-Bereich anzeigen, neue Nachricht';

  @override
  String get kodaShow => 'Koda-Bereich anzeigen';

  @override
  String timerPaused(int minutes) {
    return 'Pausiert · $minutes Min.';
  }

  @override
  String timerFocus(int minutes) {
    return 'Fokus · $minutes Min.';
  }

  @override
  String get timerBreakTime => 'Pausenzeit';

  @override
  String timerBreak(int minutes) {
    return 'Pause · $minutes Min.';
  }

  @override
  String timerStart(int minutes) {
    return 'Fokuszeit starten ($minutes Min.)';
  }

  @override
  String get timerPause => 'Pausieren';

  @override
  String timerStartBreak(int minutes) {
    return 'Pause starten ($minutes Min.)';
  }

  @override
  String get timerFinish => 'Beenden';

  @override
  String get timerSkipBreak => 'Pause überspringen';

  @override
  String get timerEndBreak => 'Pause beenden';

  @override
  String get breakOver =>
      'Die Pause ist vorbei. Mach weiter, wenn du so weit bist.';

  @override
  String movementReminder(int minutes) {
    return 'Du arbeitest seit $minutes Minuten. Eine kurze Pause? Steh auf und beweg dich ein bisschen.';
  }

  @override
  String get notNow => 'Jetzt nicht';

  @override
  String get startBreak => 'Pause starten';

  @override
  String sessionRestored(String when) {
    return 'Dein Code vom letzten Mal ist wieder da ($when).';
  }

  @override
  String connectionErrorDetail(String error) {
    return 'Verbindungsfehler: $error';
  }

  @override
  String get hintFailed => 'Kein Tipp abrufbar. Versuche es erneut.';

  @override
  String get codeEditorTitle => 'Code-Editor';

  @override
  String percent(int value) {
    return '$value %';
  }

  @override
  String hintTooltip(String key) {
    return 'Tipp holen ($key + Umschalt + Enter)';
  }

  @override
  String nextHintButton(int level, int max) {
    return 'Nächster Tipp ($level/$max)';
  }

  @override
  String get getHint => 'Tipp holen';

  @override
  String runTooltip(String key) {
    return 'Ausführen ($key + Enter)';
  }

  @override
  String get running => 'Läuft…';

  @override
  String get run => 'Ausführen';

  @override
  String get codeEditorLabel => 'Code-Editor';

  @override
  String codeEditorHint(String key) {
    return 'Tab zum Einrücken, Esc zum Verlassen des Editors. $key + Enter zum Ausführen.';
  }

  @override
  String get codeEditorPlaceholder => '// Schreib deinen C-Code hier...';

  @override
  String get tabTerminal => 'TERMINAL';

  @override
  String get tabCompare => 'VERGLEICH';

  @override
  String get clear => 'Leeren';

  @override
  String get terminalIdle => 'Drück auf Ausführen...';

  @override
  String get kodaSubtitle => 'C-Programmier-Tutor';

  @override
  String get online => 'Online';

  @override
  String get kodaHide => 'Koda-Bereich ausblenden';

  @override
  String get kodaEmpty => 'Führ deinen Code aus oder\nfrag mich etwas!';

  @override
  String get kodaThinking => 'Koda denkt nach…';

  @override
  String hintLevel(int level, int max) {
    return 'Tipp $level/$max';
  }

  @override
  String get nextHint => 'Nächster Tipp';

  @override
  String get kodaInputHint => 'Frag Koda etwas…';

  @override
  String get send => 'Senden';

  @override
  String get runningShort => 'Läuft';

  @override
  String breakDialogBody(int work, int rest) {
    return 'Du warst $work Minuten konzentriert. Steh für $rest Minuten auf, beweg dich, trink etwas Wasser. Dein Code wartet hier auf dich.';
  }

  @override
  String get starterGreeting => 'Hallo Welt!';

  @override
  String get readAloudCodeExample => 'Codebeispiel';

  @override
  String get progressRingDone => 'erledigt';

  @override
  String get lessonTitle => 'Lektion';

  @override
  String lessonCardOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String lessonCardLabel(int current, int total) {
    return 'Karte $current von $total';
  }

  @override
  String lessonGoToCard(int number) {
    return 'Zu Karte $number';
  }

  @override
  String get lessonPrev => 'Zurück';

  @override
  String get lessonNext => 'Weiter';

  @override
  String get lessonFinish => 'Lektion abschließen';

  @override
  String get lessonKeysHint =>
      'Du kannst auch mit den Tasten ← → zwischen den Karten wechseln.';

  @override
  String get lessonDoneTitle => 'Lektion abgeschlossen!';

  @override
  String get lessonDoneBody =>
      'Probier das Gelernte jetzt in einer Aufgabe aus.';

  @override
  String lessonPointsEarned(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points Punkte',
      one: '+1 Punkt',
    );
    return '$_temp0';
  }

  @override
  String get lessonAlreadyDone => 'Diese Lektion hast du schon abgeschlossen.';

  @override
  String get lessonRestart => 'Von vorn beginnen';

  @override
  String get lessonToProblems => 'Zu den Aufgaben';

  @override
  String get lessonFinishedMark => 'Lektion abgeschlossen';

  @override
  String lessonEditableCode(String key) {
    return 'Bearbeitbarer Code. $key + Enter zum Ausführen, Esc zum Verlassen des Codefelds.';
  }

  @override
  String get lessonOutput => 'Ausgabe';

  @override
  String get lessonNoOutput => '(Das Programm hat nichts ausgegeben.)';

  @override
  String get lessonInputHint =>
      'Das Programm wartet auf eine Eingabe: tippen und Enter drücken';

  @override
  String get lessonStop => 'Stoppen';

  @override
  String get lessonResetCode => 'Zurück zum Beispiel';

  @override
  String get lessonEdited => 'bearbeitet';

  @override
  String get lessonChallengeTitle => 'Du bist dran';

  @override
  String get lessonChallengePass =>
      'Richtig! Deine Ausgabe stimmt mit der erwarteten überein.';

  @override
  String get lessonCompileProblem =>
      'Der Code lässt sich noch nicht kompilieren. Die Meldung des Compilers steht unten.';

  @override
  String get lessonRunUnavailable =>
      'Der Code konnte gerade nicht ausgeführt werden. Prüfe deine Verbindung und versuch es noch einmal.';

  @override
  String get predictTitle => 'Vorhersagen';

  @override
  String get predictPrompt => 'Was gibt dieses Programm aus?';

  @override
  String get predictTypeHint => 'Schreib deine Vermutung';

  @override
  String get predictReveal => 'Ausführen und nachsehen';

  @override
  String get predictYourGuess => 'Deine Vermutung';

  @override
  String get predictActual => 'Tatsächliche Ausgabe';

  @override
  String get predictRight => 'Deine Vermutung stimmt!';

  @override
  String get predictDifferent =>
      'Deine Vermutung war etwas anders, und das ist in Ordnung. Vergleich die beiden nebeneinander.';

  @override
  String get quizTitle => 'Kurze Frage';

  @override
  String get quizRight => 'Richtig!';

  @override
  String get quizNotQuite => 'Nicht ganz.';

  @override
  String quizOptionLabel(String option, int number) {
    return '$option. Option $number';
  }

  @override
  String get fillGapTitle => 'Füll die Lücke';

  @override
  String fillGapBlank(int number) {
    return 'Lücke $number';
  }

  @override
  String get fillGapAllRight => 'Alles richtig!';

  @override
  String fillGapSomeRight(int right, int total) {
    return '$right von $total Lücken stimmen. Schau dir die markierte noch einmal an.';
  }

  @override
  String get checkAnswer => 'Prüfen';

  @override
  String get showAnswer => 'Lösung zeigen';

  @override
  String get lessonHint => 'Tipp';

  @override
  String get lessonNextHint => 'Nächster Tipp';

  @override
  String get spotBugTitle => 'Finde den Fehler';

  @override
  String get spotBugPrompt =>
      'Tippe auf die falsche Zeile oder wähle sie mit den Pfeiltasten und drück Enter.';

  @override
  String get spotBugFound => 'Gefunden!';

  @override
  String get spotBugNotThis =>
      'Diese Zeile sieht gut aus. Schau dir eine andere an.';

  @override
  String spotBugLineLabel(int number, String code) {
    return 'Zeile $number: $code';
  }

  @override
  String get lessonKodaExplain => 'Anders erklären';

  @override
  String get lessonKodaAsk => 'Frag zu diesem Beispiel';

  @override
  String get lessonKodaAskHint => 'Frag Koda etwas zu dieser Karte…';

  @override
  String get lessonKodaUnavailable =>
      'Koda ist gerade nicht erreichbar. Versuch es gleich noch einmal.';

  @override
  String get reflectTitle => 'In deinen Worten';

  @override
  String get reflectHint => 'Schreib ein, zwei Sätze…';

  @override
  String get reflectSend => 'Koda zeigen';

  @override
  String get lessonKodaHide => 'Koda schließen';

  @override
  String get lessonPracticeTitle => 'Jetzt üben';

  @override
  String lessonRefresher(String card) {
    return 'Auffrischen: $card';
  }

  @override
  String get lessonRefresherHint =>
      'Öffnet die Lektionskarte, auf der diese Aufgabe aufbaut.';

  @override
  String get lessonSimpler => 'Einfacher erklärt';

  @override
  String get glossaryTitle => 'Glossar';

  @override
  String get glossarySubtitle =>
      'Wörter, die in C oft vorkommen, kurz erklärt.';

  @override
  String get glossarySearch => 'Begriffe suchen…';

  @override
  String get glossaryNoMatch => 'Kein Begriff passt zu dieser Suche.';

  @override
  String get glossaryOpen => 'Im Glossar öffnen';

  @override
  String glossaryTermLabel(String term) {
    return '$term, Glossarbegriff';
  }

  @override
  String glossaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Begriffe',
      one: '1 Begriff',
    );
    return '$_temp0';
  }

  @override
  String get pageGlossaryHint => 'Wörter und kurze Erklärungen';

  @override
  String get traceTitle => 'Schritt für Schritt';

  @override
  String traceStepOf(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String traceStepLabel(int step, int total, int line) {
    return 'Schritt $step von $total: Zeile $line wurde ausgeführt.';
  }

  @override
  String get traceNext => 'Weiter';

  @override
  String get traceBack => 'Zurück';

  @override
  String get traceRestart => 'Neu starten';

  @override
  String get tracePlay => 'Abspielen';

  @override
  String get tracePause => 'Pausieren';

  @override
  String get traceVariables => 'Variablen';

  @override
  String get traceNoVars => 'Noch keine Variablen.';

  @override
  String get traceChanged => 'geändert';

  @override
  String get traceJump => 'Zu Schritt springen';

  @override
  String get traceIntro =>
      'Drück auf Weiter: Jeder Schritt führt eine Zeile aus und aktualisiert Variablen und Ausgabe.';

  @override
  String get memTitle => 'Speicher';

  @override
  String get memStack => 'Stack (lokale Variablen)';

  @override
  String get memHeap => 'Heap (von malloc)';

  @override
  String get memFreed => 'freigegeben';

  @override
  String memBytes(int n) {
    return '$n Byte';
  }

  @override
  String memPointsTo(String name, String target) {
    return '$name zeigt auf $target';
  }

  @override
  String memPointsNull(String name) {
    return '$name zeigt nirgendwohin (NULL)';
  }

  @override
  String get memDangling => 'zeigt auf einen freigegebenen Block';

  @override
  String memAddress(String addr) {
    return 'Adresse $addr';
  }

  @override
  String get memEmpty => 'Noch nichts im Speicher.';

  @override
  String get memShortAddresses => 'Adressen sind gekürzt; echte sind länger.';

  @override
  String get lessonLeftTitle => 'Fast geschafft!';

  @override
  String get lessonLeftBody =>
      'Um die Lektion abzuschließen, probiere jede dieser Übungen einmal aus. Sie müssen nicht richtig sein.';

  @override
  String lessonLeftItem(int card, String title, String task) {
    return '$card. $title: $task';
  }

  @override
  String get lessonTaskRun => 'Beispiel ausführen';

  @override
  String get lessonTaskChallenge => 'Aufgabe ausprobieren';

  @override
  String get lessonTaskPredict => 'Vorhersage prüfen';

  @override
  String get lessonTaskQuiz => 'Frage beantworten';

  @override
  String get lessonTaskFillGap => 'Lücken füllen';

  @override
  String get lessonTaskSpotBug => 'Fehler finden';

  @override
  String get lessonTaskTrace => 'Schritt für Schritt bis zum Ende';

  @override
  String get pgPrintfTitle => 'printf-Werkbank';

  @override
  String get pgFormat => 'Format';

  @override
  String get pgValue => 'Wert';

  @override
  String get pgSpaces =>
      '· steht für ein Leerzeichen; die eckigen Klammern zeigen Anfang und Ende der Ausgabe.';

  @override
  String get pgRealRun => 'Mit echtem Lauf prüfen';

  @override
  String get pgRealSame => 'Das echte Programm gab dasselbe aus.';

  @override
  String pgRealDiff(String out) {
    return 'Das echte Programm gab etwas anderes aus: $out';
  }

  @override
  String get pgRealUnavailable =>
      'Code kann gerade nicht laufen; das Ergebnis der App sollte trotzdem stimmen.';

  @override
  String get pgNeedInt => 'Gib eine ganze Zahl ein (zum Beispiel 42).';

  @override
  String get pgNeedReal => 'Gib eine Zahl ein (zum Beispiel 3.14).';

  @override
  String get pgNeedChar => 'Gib ein Zeichen ein.';

  @override
  String pgPartWidth(int n) {
    return 'mindestens $n Zeichen';
  }

  @override
  String get pgPartLeft => 'linksbündig';

  @override
  String get pgPartRight => 'rechtsbündig';

  @override
  String get pgPartZero => '0 statt Leerzeichen';

  @override
  String get pgPartPlus => 'Vorzeichen immer sichtbar';

  @override
  String pgPartDecimals(int n) {
    return '$n Stellen nach dem Punkt';
  }

  @override
  String pgPartMaxChars(int n) {
    return 'höchstens $n Zeichen';
  }

  @override
  String get pgPartHex => 'zur Basis 16';

  @override
  String get pgPartOctal => 'zur Basis 8';

  @override
  String get pgPartExp => 'Exponentialschreibweise';

  @override
  String get pgPartPercent => 'das %-Zeichen selbst';

  @override
  String get pgLoopTitle => 'Schleifen-Regler';

  @override
  String get pgStart => 'Start';

  @override
  String get pgEnd => 'Ende';

  @override
  String get pgStep => 'Schritt';

  @override
  String get pgCondition => 'Bedingung';

  @override
  String pgLoopRuns(int n) {
    return '$n Durchläufe';
  }

  @override
  String get pgLoopNever =>
      'Die Bedingung ist von Anfang an falsch: Die Schleife läuft nie.';

  @override
  String pgLoopAfter(String name, int value) {
    return 'Nach der Schleife: $name = $value';
  }

  @override
  String get pgLoopTooLong =>
      'Nach 50 Durchläufen angehalten: Diese Schleife ist sehr lang oder endet nie.';

  @override
  String pgDecrease(String label) {
    return '$label verringern';
  }

  @override
  String pgIncrease(String label) {
    return '$label erhöhen';
  }

  @override
  String get pgIfTitle => 'if / else-Ablauf';

  @override
  String get pgYes => 'ja';

  @override
  String get pgNo => 'nein';

  @override
  String pgIfValue(String name) {
    return 'Wert von $name';
  }

  @override
  String pgIfPrints(String name, int value, String result) {
    return 'Wenn $name = $value ist, gibt das Programm $result aus.';
  }

  @override
  String get pgPrecTitle => 'Rangfolge Schritt für Schritt';

  @override
  String get pgPrecOwn => 'Eigenen Ausdruck eingeben';

  @override
  String get pgPrecInvalid =>
      'Diesen Ausdruck konnte ich nicht lesen. Erlaubt sind Zahlen, + - * / %, < > <= >= == != und Klammern.';

  @override
  String get pgPrecDivZero => 'Division durch null: In C ist das ein Fehler.';

  @override
  String pgPrecDone(int value) {
    return 'Ergebnis: $value';
  }

  @override
  String get pgPrecTree => 'Ausdrucksbaum';

  @override
  String get pgWhyParens => 'Was in Klammern steht, kommt zuerst.';

  @override
  String get pgWhyUnary => 'Das Minuszeichen gilt zuerst.';

  @override
  String get pgWhyMultiply => '* / % kommen vor + und -.';

  @override
  String get pgWhyAdd => '+ und - kommen vor Vergleichen.';

  @override
  String get pgWhyCompare => '< > <= >= kommen vor == und !=.';

  @override
  String get pgWhyLeft =>
      'Gleichrangige Operationen gehen von links nach rechts.';

  @override
  String get pgStructTitle => 'Struct-Aufbau';

  @override
  String get pgStructHint =>
      'Ändere die Reihenfolge der Felder: Wie ändert sich das Padding?';

  @override
  String pgStructSize(String name, int size) {
    return 'sizeof(struct $name) = $size Byte';
  }

  @override
  String pgStructPadding(int n) {
    return '$n Byte Padding';
  }

  @override
  String get pgStructPaddingLabel => 'Padding';

  @override
  String pgStructReal(int size) {
    return 'Der echte Compiler ergab denselben Aufbau: sizeof = $size.';
  }

  @override
  String get pgStructRealDiff =>
      'Der echte Compiler ergab einen anderen Aufbau.';

  @override
  String pgMoveUp(String name) {
    return '$name nach oben';
  }

  @override
  String pgMoveDown(String name) {
    return '$name nach unten';
  }

  @override
  String pgStructByte(int offset, String owner) {
    return 'Byte $offset: $owner';
  }

  @override
  String get traceFiles => 'Dateien';

  @override
  String get traceFileEmpty => '(leer)';

  @override
  String get parsonsTitle => 'Zeilen ordnen';

  @override
  String get parsonsIntro =>
      'Bring die Zeilen per Ziehen oder mit den Pfeilen in die richtige Reihenfolge.';

  @override
  String get parsonsIntroAside =>
      'Leg Zeilen, die nicht dazugehören, beiseite.';

  @override
  String get parsonsIntroIndent =>
      'Stell auch die Einrückung für verschachtelte Blöcke ein.';

  @override
  String get parsonsKeys =>
      'Tastatur: Leertaste nimmt eine Zeile auf, ↑ ↓ verschieben sie, Leertaste legt sie ab.';

  @override
  String get parsonsAside => 'Beiseitegelegt';

  @override
  String get parsonsCheck => 'Reihenfolge prüfen';

  @override
  String get parsonsRight =>
      'Richtige Reihenfolge! Führ es aus, wenn du die Ausgabe sehen willst.';

  @override
  String get parsonsMissing =>
      'Eine Zeile fehlt: Schau bei den beiseitegelegten nach.';

  @override
  String parsonsExtra(String line) {
    return '$line gehört nicht in dieses Programm.';
  }

  @override
  String parsonsBefore(String a, String b) {
    return 'Die Zeile $a sollte vor $b kommen.';
  }

  @override
  String parsonsIndentWrong(String line) {
    return 'Die Einrückung von $line stimmt nicht.';
  }

  @override
  String get parsonsUp => 'Nach oben';

  @override
  String get parsonsDown => 'Nach unten';

  @override
  String get parsonsIndentIn => 'Einrücken';

  @override
  String get parsonsIndentOut => 'Ausrücken';

  @override
  String get parsonsSetAside => 'Beiseitelegen';

  @override
  String get parsonsPutBack => 'Zurück ins Programm';

  @override
  String parsonsRow(int n, String line) {
    return 'Zeile $n: $line';
  }

  @override
  String parsonsRowIndent(int n) {
    return 'Einrückung $n';
  }

  @override
  String get parsonsPicked => 'aufgenommen, mit den Pfeilen verschieben';

  @override
  String get lessonTaskParsons => 'Zeilen ordnen';

  @override
  String get parsonsKeysIndent => '← → ändern die Einrückung.';

  @override
  String get reviewTitle => 'Wiederholung';

  @override
  String get reviewSubtitle =>
      'Ein paar kurze Fragen aus abgeschlossenen Lektionen. Überspringen ist immer in Ordnung.';

  @override
  String reviewReady(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Karten sind bereit zur Wiederholung',
      one: '1 Karte ist bereit zur Wiederholung',
    );
    return '$_temp0';
  }

  @override
  String get reviewStart => 'Wiederholen';

  @override
  String reviewFrom(String topic, String card) {
    return '$topic · $card';
  }

  @override
  String get reviewSkip => 'Überspringen';

  @override
  String get reviewDone =>
      'Das war\'s für heute. Diese Karten kommen in ein paar Tagen wieder.';

  @override
  String get reviewNothing =>
      'Gerade gibt es nichts zu wiederholen. Wenn du eine Lektion abschließt, kommen ihre Fragen hierher zurück.';

  @override
  String get setReviewDeck => 'Wiederholungskarten';

  @override
  String get setReviewDeckDesc =>
      'Fragen aus abgeschlossenen Lektionen ein paar Tage später auf dem Dashboard wieder zeigen.';

  @override
  String get errorHelpTitle => 'Was könnte los sein?';

  @override
  String get errorHelpWarningTitle =>
      'Das Programm lief, aber dem Compiler ist etwas aufgefallen';

  @override
  String errorHelpLine(int line) {
    return 'Zeile $line';
  }

  @override
  String errorHelpOpenCard(String title) {
    return 'Zur Lektion: $title';
  }

  @override
  String get errorHelpRawWarnings => 'Compiler-Warnungen';

  @override
  String get mistakesTitle => 'Fehlerheft';

  @override
  String get mistakesSubtitle =>
      'Hier sammeln sich die Stellen, die dir schwergefallen sind; du kannst das Thema öffnen und noch einmal hinsehen. Nur du siehst dieses Heft.';

  @override
  String get mistakesCodeSection => 'In deinem Code';

  @override
  String get mistakesQuestionsSection => 'Knifflige Fragen';

  @override
  String get mistakesEmpty =>
      'Dein Heft ist noch leer. Wenn dir eine Frage schwerfällt oder dein Code sich nicht kompilieren lässt, wird es hier notiert.';

  @override
  String get mistakesOff =>
      'Das Fehlerheft ist aus, es wird nichts Neues notiert. Du kannst es in den Einstellungen unter „Fehlerheft“ einschalten.';

  @override
  String get mistakesGotIt => 'Verstanden';

  @override
  String get mistakesClear => 'Heft leeren';

  @override
  String get mistakesClearConfirm =>
      'Alles im Heft löschen? Das lässt sich nicht rückgängig machen.';

  @override
  String get mistakesClearYes => 'Leeren';

  @override
  String get mistakesInDeck => 'In deinen Wiederholungskarten';

  @override
  String mistakesSeen(String date) {
    return 'Zuletzt: $date';
  }

  @override
  String get mistakesTypeQuiz => 'Frage';

  @override
  String get mistakesTypePredict => 'Vorhersage';

  @override
  String get mistakesTypeFillGap => 'Lücken füllen';

  @override
  String get mistakesTypeSpotBug => 'Finde den Fehler';

  @override
  String get mistakesTypeChallenge => 'Probier es selbst';

  @override
  String get mistakesLink => 'Mein Fehlerheft';

  @override
  String get setMistakeNotebook => 'Fehlerheft';

  @override
  String get setMistakeNotebookDesc =>
      'Notiere deine falschen ersten Antworten, schwierige Aufgaben und Compilerfehler in deinem Code in einem Heft, das nur du siehst. Was oft vorkommt, kommt zu deinen Wiederholungskarten.';

  @override
  String get insightsAskTitle => 'Die Lektionen gemeinsam verbessern?';

  @override
  String get insightsAskBody =>
      'Um die Karten zu finden, die verwirren, dürfen wir anonym zählen, was auf den Karten passiert? Es werden nur Zahlen gesendet: wie oft eine Karte geöffnet wird, ob die erste Antwort richtig oder falsch war, ob sie übersprungen wurde, ob „Anders erklären“ oder ein Tipp genutzt wurde und ungefähr wie lange du auf ihr warst.';

  @override
  String get insightsAskWhat =>
      'Dein Name, deine E-Mail, deine Antworten, dein Code und wer du bist werden nie gesendet. Du kannst das jederzeit in den Einstellungen ändern.';

  @override
  String get insightsAskYes => 'Ja, teilen';

  @override
  String get insightsAskNo => 'Nicht teilen';

  @override
  String get setShareInsights => 'Anonyme Zahlen zu Lektionskarten';

  @override
  String get setShareInsightsDesc =>
      'Zähle anonym, wie oft Karten geöffnet werden, ob die erste Antwort richtig oder falsch war und ob sie übersprungen wurden. Wer du bist, deine Antworten und dein Code werden nie gesendet.';

  @override
  String get insightsChoiceYes => 'Teilen';

  @override
  String get insightsChoiceNo => 'Nicht teilen';

  @override
  String get insightsChoiceAsk => 'Später fragen';

  @override
  String get privacyTitle => 'Datenschutzhinweis';

  @override
  String privacyUpdated(String date) {
    return 'Zuletzt aktualisiert: $date';
  }

  @override
  String get privacyRead => 'Datenschutzhinweis lesen';

  @override
  String get privacyBeforeSignUp =>
      'Vor der Registrierung: wie deine Daten verarbeitet werden';

  @override
  String get practiceOneMore => 'Noch eine';

  @override
  String practiceVariant(int n, int total) {
    return 'Eine ähnliche Übung · $n/$total';
  }

  @override
  String get runTimeout => 'Zeitlimit erreicht (10 s)';

  @override
  String get runOutputTooLong => 'Ausgabe zu lang (Grenze 1 MB)';

  @override
  String get traceCantCompile =>
      'Der Code lässt sich nicht kompilieren und kann deshalb nicht Schritt für Schritt verfolgt werden. Drück zuerst auf Ausführen, um den Fehler zu sehen.';

  @override
  String traceNotSupported(String what, int line) {
    return 'Die Schritt-für-Schritt-Ansicht unterstützt `$what` (Zeile $line) noch nicht. Ausführen kannst du das Programm trotzdem.';
  }

  @override
  String traceStopped(String why) {
    return 'Das Programm hat hier angehalten: $why';
  }

  @override
  String traceWhyUninitialized(String name) {
    return '`$name` wurde benutzt, bevor es einen Wert bekommen hat.';
  }

  @override
  String traceWhyOutOfBounds(String name) {
    return 'Es wurde außerhalb des Arrays `$name` zugegriffen.';
  }

  @override
  String get traceWhyAfterFree =>
      'Es wurde Speicher benutzt, der mit `free` schon zurückgegeben war.';

  @override
  String traceWhyGone(String name) {
    return '`$name` gibt es nicht mehr: Der Block oder die Funktion, zu der es gehörte, ist zu Ende.';
  }

  @override
  String get traceWhyNull =>
      'Es wurde ein NULL-Zeiger benutzt, der nirgendwohin zeigt.';

  @override
  String get traceWhyDivZero => 'Division durch null.';

  @override
  String get traceWhyTooDeep =>
      'Zu viele verschachtelte Aufrufe; die Rekursion hört vielleicht nie auf.';

  @override
  String traceWhyNoReturn(String name) {
    return '`$name` endete, ohne einen Wert zurückzugeben.';
  }

  @override
  String traceWhyNoTerminator(String name) {
    return 'Der Text in `$name` hat kein `\\0` am Ende.';
  }

  @override
  String traceWhyOther(String detail) {
    return 'Etwas, das C nicht erlaubt, ist passiert ($detail).';
  }

  @override
  String get traceStepLimit =>
      'Die Verfolgung dauerte zu lange und hat hier angehalten; das Programm steckt vielleicht in einer Schleife, die nie endet.';

  @override
  String get traceNeedsInput =>
      'Das Programm wollte mehr Eingaben. Die Schritt-für-Schritt-Ansicht nimmt, was du beim letzten Ausführen im Terminal eingegeben hast: Drück zuerst auf Ausführen und gib die Eingaben ein.';

  @override
  String get traceNothing =>
      'In diesem Programm gibt es keine Schritte zum Verfolgen.';

  @override
  String traceUsesInput(String input) {
    return 'Als Eingabe dient, was du beim letzten Ausführen getippt hast: $input';
  }

  @override
  String get classesTitle => 'Klassen';

  @override
  String get classesSubtitle =>
      'Tritt mit dem Code deiner Lehrkraft einer Klasse bei und sieh hier deine Aufgaben.';

  @override
  String get classesLink => 'Meine Klassen';

  @override
  String get classesJoinTitle => 'Einer Klasse beitreten';

  @override
  String get classesJoinHint => 'Klassencode (z. B. K7M2QX)';

  @override
  String get classesJoin => 'Beitreten';

  @override
  String classesJoinedNow(String name) {
    return 'Du bist $name beigetreten.';
  }

  @override
  String get classesNone =>
      'Du bist noch in keiner Klasse. Wenn deine Lehrkraft dir einen Code gegeben hat, gib ihn oben ein.';

  @override
  String classesTeacher(String name) {
    return 'Lehrkraft: $name';
  }

  @override
  String get classesAssignments => 'Aufgaben';

  @override
  String get classesNoAssignments => 'Noch keine Aufgaben.';

  @override
  String get classesDone => 'Erledigt';

  @override
  String get classesLeave => 'Klasse verlassen';

  @override
  String classesLeaveConfirm(String name) {
    return 'Diese Klasse verlassen ($name)? Deine Lehrkraft sieht deinen Fortschritt dann nicht mehr.';
  }

  @override
  String get classesLeaveYes => 'Verlassen';

  @override
  String get classesWhatTeacherSees =>
      'Deine Lehrkraft sieht deinen Namen, welche Aufgaben du erledigt hast und wie weit du in jeder Lektion gekommen bist. Nicht deine Punkte, deine Antworten oder dein Fehlerheft. Deine Mitschüler sehen deinen Namen nicht.';

  @override
  String get classesTeaching => 'Deine Klassen als Lehrkraft';

  @override
  String get classesCreateHint => 'Name der neuen Klasse (z. B. 9a)';

  @override
  String get classesCreate => 'Klasse anlegen';

  @override
  String classesCode(String code) {
    return 'Code: $code';
  }

  @override
  String classesCounts(int members, int assignments) {
    return 'Lernende: $members · Aufgaben: $assignments';
  }

  @override
  String classShareCode(String code) {
    return 'Gib deinen Lernenden diesen Code: $code';
  }

  @override
  String get classCopy => 'Code kopieren';

  @override
  String get classCopied => 'Code kopiert.';

  @override
  String get classEditAssignments => 'Aufgaben bearbeiten';

  @override
  String get classSave => 'Speichern';

  @override
  String get classSaved => 'Aufgaben gespeichert.';

  @override
  String get classLessons => 'Lektionen';

  @override
  String get classProblems => 'Aufgaben zum Programmieren';

  @override
  String get classStudents => 'Lernende';

  @override
  String get classNoStudents =>
      'Noch ist niemand beigetreten. Teile den Code mit deinen Lernenden.';

  @override
  String get classUnnamed => '(ohne Namen)';

  @override
  String get classRemove => 'Aus der Klasse nehmen';

  @override
  String classRemoveConfirm(String name) {
    return 'Diese Person aus der Klasse nehmen? ($name)';
  }

  @override
  String get classRemoveYes => 'Entfernen';

  @override
  String get classHowFar => 'Wie weit sie in den Lektionen gekommen sind';

  @override
  String classCardReached(int card, int n, int total) {
    return 'Karte $card: $n/$total';
  }

  @override
  String classFinished(int n, int total) {
    return 'Fertig: $n/$total';
  }

  @override
  String classProblemStats(int done, int started, int total) {
    return 'Fertig $done · daran gearbeitet $started · von $total';
  }

  @override
  String get classNothingAssigned =>
      'Du hast noch nichts aufgegeben. Wähle Lektionen und Aufgaben mit „Aufgaben bearbeiten“.';

  @override
  String get classDelete => 'Klasse löschen';

  @override
  String get classDeleteConfirm =>
      'Die Klasse löschen? Die Lernenden verlassen sie; ihr Fortschritt bleibt in ihren eigenen Konten.';

  @override
  String get classDeleteYes => 'Löschen';

  @override
  String get classErrBadCode => 'Keine Klasse hat diesen Code.';

  @override
  String get classErrNotTeacher =>
      'Zum Anlegen von Klassen brauchst du ein Lehrkraft-Konto.';

  @override
  String get classErrOwn =>
      'Du kannst deiner eigenen Klasse nicht als Lernende(r) beitreten.';

  @override
  String get classErrFull => 'Diese Klasse ist voll.';

  @override
  String get classErrTooManyJoined => 'Du kannst in höchstens 10 Klassen sein.';

  @override
  String get classErrTooManyClasses =>
      'Du kannst höchstens 20 Klassen anlegen.';

  @override
  String get classErrBadName => 'Gib der Klasse einen Namen mit 1–60 Zeichen.';

  @override
  String get classErrTooMany => 'Warte kurz und versuch es noch einmal.';

  @override
  String get classErrGeneric =>
      'Etwas ist schiefgelaufen. Versuch es noch einmal.';
}
