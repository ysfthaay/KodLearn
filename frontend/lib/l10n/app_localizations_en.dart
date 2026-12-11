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

  @override
  String get backToDashboard => 'Back to Dashboard';

  @override
  String get backToDashboardHint => 'Back to your problems and progress';

  @override
  String get readAloudStop => 'Stop reading';

  @override
  String get readAloud => 'Read aloud';

  @override
  String get close => 'Close';

  @override
  String get pageDashboard => 'Dashboard';

  @override
  String get pageDashboardHint => 'Home screen';

  @override
  String get pageProfile => 'Profile';

  @override
  String get pageProfileHint => 'Statistics and progress';

  @override
  String get pageAccessibility => 'Accessibility';

  @override
  String get pageAccessibilityHint =>
      'Calm Mode, Focus Mode, text size and other settings';

  @override
  String get paletteSearchHint => 'Search topics, problems or pages…';

  @override
  String get paletteNoResults => 'No results.';

  @override
  String get paletteKeyMove => 'move';

  @override
  String get paletteKeyOpen => 'open';

  @override
  String paletteResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get kindPage => 'Page';

  @override
  String get kindTopic => 'Topic';

  @override
  String get kindProblem => 'Problem';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get presetCalmTitle => 'Calm Mode';

  @override
  String get presetCalmDescription =>
      'No motion, video or glow. A simple ✓ message for a correct answer.';

  @override
  String get presetFocusTitle => 'Focus Mode';

  @override
  String get presetFocusDescription =>
      'A plain editor, a one-card home screen and a highlight on the line you are on.';

  @override
  String get presetStepsTitle => 'Step by Step';

  @override
  String get presetStepsDescription =>
      'Problems are split into small steps, hints come one at a time, and Koda keeps it short and clear.';

  @override
  String get choiceOn => 'On';

  @override
  String get choiceOff => 'Off';

  @override
  String get setGroupLook => 'Appearance and motion';

  @override
  String get setTheme => 'Theme';

  @override
  String get setThemeDesc =>
      'A dark theme is easier on light-sensitive eyes. \"System\" follows your device\'s light/dark setting.';

  @override
  String get choiceSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get setTextSize => 'Text size';

  @override
  String get setTextSizeDesc => 'Makes the text bigger on every page.';

  @override
  String get choiceNormal => 'Normal';

  @override
  String get textLarge => 'Large';

  @override
  String get textXLarge => 'Very large';

  @override
  String get setReduceMotion => 'Reduce motion';

  @override
  String get setReduceMotionDesc =>
      'Page transitions, sliding cards, videos and confetti stop. \"System\" follows your device\'s setting.';

  @override
  String get setCalmVisuals => 'Calm visuals';

  @override
  String get setCalmVisualsDesc =>
      'No background video or glow, and softer colours.';

  @override
  String get setCelebration => 'Celebration for a correct answer';

  @override
  String get setCelebrationDesc => 'Confetti, a simple ✓ message, or nothing.';

  @override
  String get celebrationConfetti => 'Confetti';

  @override
  String get choicePlain => 'Simple';

  @override
  String get setLineSpacing => 'Line spacing';

  @override
  String get setLineSpacingDesc => 'Spaces lines out to make reading easier.';

  @override
  String get spacingRelaxed => 'Relaxed';

  @override
  String get setReadingFont => 'Reading-friendly font';

  @override
  String get setReadingFontDesc =>
      'Lexend: a font designed for reading fluency, with letters that are easier to tell apart.';

  @override
  String get setGroupFocus => 'Focus';

  @override
  String get setEditorFocus => 'Plain editor';

  @override
  String get setEditorFocusDesc =>
      'The editor opens with the Koda panel closed: only the task, the code and the terminal show. Koda is one click away in the top bar.';

  @override
  String get setSimpleDashboard => 'One-card home screen';

  @override
  String get setSimpleDashboardDesc =>
      'The home screen shows only your next problem, on one big card. The full list is one click away.';

  @override
  String get setLineHighlight => 'Highlight the current line';

  @override
  String get setLineHighlightDesc =>
      'The line with the cursor is gently tinted, so you don\'t lose your place.';

  @override
  String get setTaskCardOpen => 'Start with the task card open';

  @override
  String get setTaskCardOpenDesc =>
      'The task and the expected output stay open at the top of the editor.';

  @override
  String get setFocusTimer => 'Focus timer';

  @override
  String get setFocusTimerDesc =>
      'Adds a calm timer to the editor\'s top bar. You start it; it counts minute by minute and suggests you get up during the break. Stopping it has no penalty.';

  @override
  String get timer15 => '15 / 5 min';

  @override
  String get timer25 => '25 / 5 min';

  @override
  String get setMovementReminder => 'Movement break reminder';

  @override
  String get setMovementReminderDesc =>
      'Suggests a short break after 40 minutes of coding without a pause. A 5-minute pause resets it.';

  @override
  String get setGroupKoda => 'Koda and hints';

  @override
  String get setKodaTone => 'Koda\'s tone';

  @override
  String get setKodaToneDesc =>
      'Plain: short, literal, concrete sentences; no emoji, idioms or over-the-top praise. Warm: an encouraging teacher.';

  @override
  String get toneWarm => 'Warm';

  @override
  String get tonePlain => 'Plain';

  @override
  String get setKodaLength => 'Answer length';

  @override
  String get setKodaLengthDesc => 'Short: at most 2–3 sentences.';

  @override
  String get lengthShort => 'Short';

  @override
  String get setProgressiveHints => 'Hints one at a time';

  @override
  String get setProgressiveHintsDesc =>
      'First a nudge, then the line, then what is wrong. It never gives you the code; you ask for the next one.';

  @override
  String get setStepChecklists => 'Step-by-step problems';

  @override
  String get setStepChecklistsDesc =>
      'The task card splits the problem into 3–5 small steps; the progress bar fills as you tick them off. Koda focuses on your next step.';

  @override
  String get setShowToasts => 'Info messages';

  @override
  String get setShowToastsDesc =>
      'For example the \"Last session\" notice. Error messages always show.';

  @override
  String get setRotateTips => 'Rotate the tip card automatically';

  @override
  String get setRotateTipsDesc =>
      'When off, the tip changes only when you ask.';

  @override
  String get setGroupPressure => 'Lower the pressure';

  @override
  String get setShowStreak => 'Show the daily streak';

  @override
  String get setShowStreakDesc =>
      'When off, the streak counter and day dots are hidden.';

  @override
  String get setRestDays => 'Rest day';

  @override
  String get setRestDaysDesc =>
      'Taking one day off a week doesn\'t break your streak. That day shows with a moon in the week row.';

  @override
  String get setShowLeaderboard => 'Show the leaderboard';

  @override
  String get setShowLeaderboardDesc =>
      'When off, the leaderboard card is hidden.';

  @override
  String get setHideMe => 'Hide me from the leaderboard';

  @override
  String get setHideMeDesc =>
      'Nobody sees your name on the leaderboard; the list continues with the people after you.';

  @override
  String get setGroupReading => 'Reading';

  @override
  String get setReadAloud => 'Read aloud';

  @override
  String get setReadAloudDesc =>
      'Adds a speaker button next to the task and Koda\'s answers, read by your browser\'s voice for your language. The text never leaves your device. If your device has no voice for the language, the button doesn\'t show.';

  @override
  String get setBannerSubtitle =>
      'Make KodLearn work for you. Changes apply right away.';

  @override
  String get setResetDefaults => 'Back to defaults';

  @override
  String get setActiveModes => 'Active modes';

  @override
  String get none => 'None';

  @override
  String get setChangedCount => 'Changed settings';

  @override
  String get setDefault => 'Default';

  @override
  String get setSettings => 'Settings';

  @override
  String get setSettingsHint =>
      'Ready-made modes and all accessibility settings';

  @override
  String get setResetBody =>
      'All your accessibility settings go back to how they started.';

  @override
  String get cancel => 'Cancel';

  @override
  String get setReset => 'Reset';

  @override
  String get setPresets => 'Ready-made Modes';

  @override
  String get setPresetsDesc =>
      'A mode turns on several settings at once. Combine as many modes as you like, then fine-tune each setting.';

  @override
  String get presetBadgeOn => 'ON';

  @override
  String get presetBadge => 'MODE';

  @override
  String setGroupChanged(int count) {
    return '$count changed';
  }

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get setChangedTitle => 'Changed Settings';

  @override
  String get setAllDefault => 'All settings are at their defaults.';

  @override
  String get ready => 'Ready';

  @override
  String setComingSoonDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settings marked \"Coming soon\" aren\'t ready yet',
      one: '1 setting marked \"Coming soon\" isn\'t ready yet',
    );
    return '$_temp0. If you pick a mode, they are saved too and start working once they\'re ready.';
  }

  @override
  String get setShortcut => 'Shortcut';

  @override
  String get setShortcutDesc =>
      'To get here from any page, press the shortcut and type \"Accessibility\".';

  @override
  String get authFillAll => 'Please fill in all fields.';

  @override
  String get authEmailPasswordEmpty => 'Email and password can\'t be empty.';

  @override
  String get errorGeneric => 'Something went wrong.';

  @override
  String get authEnterEmail => 'Enter an email address.';

  @override
  String get authInvalidEmail => 'Invalid email address.';

  @override
  String get authTooMany => 'Too many attempts. Try again in a few minutes.';

  @override
  String get errorConnection => 'Connection error.';

  @override
  String get authRegisterTitle => 'Join Us';

  @override
  String get authLoginTitle => 'Welcome Back';

  @override
  String get authRegisterSubtitle => 'Create a new KodLearn account';

  @override
  String get authLoginSubtitle => 'Sign in to KodLearn';

  @override
  String get authFirstName => 'First name';

  @override
  String get authLastName => 'Last name';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authForgotLink => 'Forgot password?';

  @override
  String get authRegister => 'Sign Up';

  @override
  String get authLogin => 'Sign In';

  @override
  String get authHaveAccount => 'Already have an account? ';

  @override
  String get authNoAccount => 'No account yet? ';

  @override
  String get authForgotTitle => 'Forgot Your Password?';

  @override
  String get authForgotBody =>
      'Enter the email address on your account; we\'ll send the reset link there.';

  @override
  String get authSendLink => 'Send Link';

  @override
  String get authRemembered => 'Remembered it? ';

  @override
  String get authSentTitle => 'We Sent the Link';

  @override
  String get authBackToLogin => 'Back to Sign In';

  @override
  String get heroBadge => 'From zero to advanced with C';

  @override
  String get heroSubtitle =>
      'Step-by-step problems, instant feedback and a journey that grows with you.';

  @override
  String get back => 'Back';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get verifyNotYet =>
      'It doesn\'t look verified yet — make sure you clicked the link in the email.';

  @override
  String get verifyResent => 'Verification email sent again.';

  @override
  String get verifyTitle => 'Verify Your Email';

  @override
  String get verifySentTo => 'We sent the verification link to:';

  @override
  String get verifyChecking => 'Checking…';

  @override
  String get verifyDone => 'I\'ve verified, check now';

  @override
  String get verifyResend => 'Send again';

  @override
  String get signOut => 'Sign out';

  @override
  String get tourLabel => 'Intro tour';

  @override
  String tourStepOf(int step, int total) {
    return '$step / $total';
  }

  @override
  String get tourSkipForNow => 'Skip for now';

  @override
  String get tourSkip => 'Skip';

  @override
  String get tourStart => 'Let\'s start';

  @override
  String get tourNext => 'Next';

  @override
  String get authSentBefore => 'We sent the password reset link to ';

  @override
  String get authSentYourEmail => 'your email address';

  @override
  String get authSentAfter => '. Check your inbox to set a new password.';

  @override
  String get heroLine1 => 'Explore the world\nof coding, shape\n';

  @override
  String get heroLine2 => 'your future.';

  @override
  String get verifyHowTo =>
      'After clicking the link in the email, press \"I\'ve verified\" — we\'ll continue automatically once we detect it.';

  @override
  String get tourTopicsTitle => 'Explore topics';

  @override
  String get tourTopicsBody =>
      'Open chapters from the \'C Programming\' menu on the left and go to each topic\'s theory page.';

  @override
  String get tourTopicsHighlight => 'Explore topics from this menu';

  @override
  String get tourProblemsTitle => 'Solve problems';

  @override
  String get tourProblemsBody =>
      'Open a problem from the list in the middle and write your C code in the editor. Every correct answer earns points.';

  @override
  String get tourProblemsHighlight => 'Solve problems here';

  @override
  String get tourKodaTitle => 'Ask Koda';

  @override
  String get tourKodaBody =>
      'If you get stuck in the editor, ask the Koda assistant on the right, or press \'Get Hint\' for a hint about a line.';

  @override
  String get tourKodaHighlight => 'Ask Koda a question';

  @override
  String get tourStreakTitle => 'Keep your streak';

  @override
  String get tourStreakBody =>
      'Your daily streak grows every day you come back. The flame on the right shows how many days in a row you have practised.';

  @override
  String get tourStreakHighlight => 'Your streak grows as you go';

  @override
  String get tourModesTitle => 'How do you like to work?';

  @override
  String get tourModesBody =>
      'If you like, pick one or more modes; they apply right away. They are not a diagnosis or a label, they only change how KodLearn looks and behaves. You can change them any time on the Accessibility page.';

  @override
  String get tourModesHighlight => 'Choosing is completely optional';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String pointsShort(int score) {
    return '$score pts';
  }

  @override
  String get courseTitle => 'C Programming';

  @override
  String get filters => 'Filters';

  @override
  String get filterCompleted => 'Completed';

  @override
  String get filterLocked => 'Locked';

  @override
  String get currentLevel => 'Current Level';

  @override
  String get completedCount => 'Completed';

  @override
  String get showAllProblems => 'Show all problems';

  @override
  String get backToNextStep => 'Back to your next step';

  @override
  String get problems => 'Problems';

  @override
  String get noProblemsInChapter => 'No problems in this chapter.';

  @override
  String streakTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '🔥 $days-Day Streak',
      one: '🔥 1-Day Streak',
    );
    return '$_temp0';
  }

  @override
  String get restDay => 'Rest day';

  @override
  String get restDayYesterday =>
      'Yesterday was a rest day; your streak is safe.';

  @override
  String get kodaTipTitle => 'Tip from Koda';

  @override
  String get nextTip => 'Next tip';

  @override
  String get quickReference => 'Quick Reference';

  @override
  String get leaderboard => 'Leaderboard';

  @override
  String get noDataYet => 'No data yet.';

  @override
  String get hiddenFromRanking => 'You don\'t appear on the leaderboard.';

  @override
  String get lockedChapter => 'Locked Chapter';

  @override
  String get quickTip1 =>
      'In C, pointers are the basis of memory management. They hold the address of data.';

  @override
  String get quickTip2 =>
      'When you use `scanf`, remember to pass the variable\'s address (&).';

  @override
  String get quickTip3 => 'Always give back memory from `malloc` with `free`.';

  @override
  String get quickTip4 =>
      'An array\'s name behaves like a pointer to its first element.';

  @override
  String get quickTip5 =>
      'Strings end with the \'\\0\' (null terminator) character.';

  @override
  String get quickTip6 =>
      'Pass a pointer to a function to change the variable directly.';

  @override
  String get quickTip7 =>
      'With `const` you can make the value a pointer points to read-only.';

  @override
  String get quickTip8 =>
      'Using the wrong format specifier in `printf` (e.g. %f instead of %d) is undefined behaviour.';

  @override
  String get quickTip9 =>
      'In `switch-case`, end every case with `break`, or it falls through.';

  @override
  String get quickTip10 => 'Structs group related data under one type.';

  @override
  String get weekdayLetters => 'M,T,W,T,F,S,S';

  @override
  String get topicExplanationSoon =>
      'A detailed explanation of this topic is coming here soon. The basic ideas, the syntax and how it\'s used in C will be explained step by step.';

  @override
  String get topicWalkthroughSoon =>
      'A multi-step, illustrated walkthrough is coming to this section soon. For now this is a placeholder.';

  @override
  String get topicCodeSoon => 'An example code block is coming here soon.';

  @override
  String get topicExplanation => 'Topic Explanation';

  @override
  String get topicExampleCode => 'Example Code';

  @override
  String get topicWalkthrough => 'Detailed Walkthrough';

  @override
  String get topicId => 'Topic ID';

  @override
  String get topicPracticeTitle => 'Ready to practise?';

  @override
  String get topicPracticeBody =>
      'Reinforce this topic with the problems on the Dashboard.';

  @override
  String get topicNotFound => 'Topic not found';

  @override
  String topicNotFoundBody(String id) {
    return 'There is no topic with this ID: \"$id\".';
  }

  @override
  String get profileNoAccess => 'No permission to read the profile data.';

  @override
  String get profileLoadFailed =>
      'The profile couldn\'t load. Check your connection and try again.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get profileEdit => 'Edit Profile';

  @override
  String get profileDeleteMine => 'Delete My Account';

  @override
  String get save => 'Save';

  @override
  String get profileDeleteTitle => 'Delete Account';

  @override
  String get profileDeleteBody =>
      'Are you sure you want to delete your account? This can\'t be undone.';

  @override
  String get profileDeleteConfirm => 'Yes, Delete';

  @override
  String get profileDeleteFailed =>
      'The account couldn\'t be deleted. Sign out, sign back in, then try again.';

  @override
  String problemsDoneOf(int done, int total) {
    return '$done / $total problems';
  }

  @override
  String get chapterDone => '✓ Done';

  @override
  String get overallProgress => 'Overall Progress';

  @override
  String overallProgressLabel(int percent) {
    return 'Overall progress $percent percent';
  }

  @override
  String get difficultySplit => 'By Difficulty';

  @override
  String difficultyDoneLabel(String difficulty, int done, int total) {
    return '$difficulty: $done of $total completed';
  }

  @override
  String get recentlyCompleted => 'Recently Completed';

  @override
  String get noCompletedYet => 'No problems completed yet.';

  @override
  String get myProfile => 'My Profile';

  @override
  String get totalScore => 'Total Score';

  @override
  String get dailyStreak => 'Daily Streak';

  @override
  String daysCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get progress => 'Progress';

  @override
  String get progressHint => 'Your activity and progress by chapter';

  @override
  String get chapterProgress => 'Chapter Progress';

  @override
  String get activity => 'Activity';

  @override
  String activityLastYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last 12 months · $count activities',
      one: 'Last 12 months · 1 activity',
    );
    return '$_temp0';
  }

  @override
  String activityOnDay(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date • $count activities',
      one: '$date • 1 activity',
    );
    return '$_temp0';
  }

  @override
  String get activityLess => 'Less';

  @override
  String get activityMore => 'More';

  @override
  String get diffNoOutput => 'Your program printed nothing.';

  @override
  String get diffSlightly =>
      'Your output is a little different from what was expected.';

  @override
  String diffOneLine(int line) {
    return 'Line $line is different.';
  }

  @override
  String diffManyLines(int count, int line) {
    return '$count lines are different, the first is line $line.';
  }

  @override
  String diffMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your output is missing $count lines.',
      one: 'Your output is missing 1 line.',
    );
    return '$_temp0';
  }

  @override
  String diffExtra(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your output has $count extra lines.',
      one: 'Your output has 1 extra line.',
    );
    return '$_temp0';
  }

  @override
  String get diffAlmost => 'Almost! ';

  @override
  String diffExtraAtEnd(String text) {
    return 'The line has an extra $text at the end.';
  }

  @override
  String diffMissingAtEnd(String text) {
    return 'The line is missing $text at the end.';
  }

  @override
  String diffMissingSpace(int col) {
    return 'A space is missing at character $col.';
  }

  @override
  String diffExtraSpace(int col) {
    return 'There is an extra space at character $col.';
  }

  @override
  String diffWrongChar(int col, String expected, String actual) {
    return 'At character $col there is $actual instead of $expected.';
  }

  @override
  String get diffSpaceWord => 'a space';

  @override
  String get taskLoading => 'Loading the task…';

  @override
  String get taskHide => 'Hide the task';

  @override
  String get taskShow => 'Show the task';

  @override
  String get task => 'Task';

  @override
  String get hide => 'Hide';

  @override
  String get show => 'Show';

  @override
  String taskReadAloud(String task, String output) {
    return '$task Expected output: $output.';
  }

  @override
  String get expectedOutput => 'Expected output';

  @override
  String taskShowWithSteps(String progress) {
    return 'Show the task, $progress steps';
  }

  @override
  String get steps => 'Steps';

  @override
  String get stepsAllDone => 'All steps done';

  @override
  String stepsCount(int done, int total) {
    return '$done/$total steps';
  }

  @override
  String stepsProgressLabel(int done, int total) {
    return 'Step progress: $done of $total';
  }

  @override
  String get statusIdleWithTask =>
      'Write your code and press Run. The expected output is on the Task card.';

  @override
  String get statusIdle => 'Write your code and press Run.';

  @override
  String get statusRunning => 'The program is running…';

  @override
  String get statusGrading => 'Checking your output…';

  @override
  String get statusGradeFailed =>
      'Your code couldn\'t be checked. Try running it again.';

  @override
  String statusLookAtLine(int line) {
    return ' Look at line $line.';
  }

  @override
  String statusCompileError(String where) {
    return 'The code doesn\'t compile yet.$where The compiler\'s message is in the terminal.';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get statusRuntimeError =>
      'The program stopped with an error or didn\'t finish within 10 seconds. Details are in the terminal.';

  @override
  String get statusRan => 'The program ran.';

  @override
  String get statusNoteContains =>
      ' The expected output was found within what you printed.';

  @override
  String get statusNoteCase => ' Upper/lower case was ignored.';

  @override
  String get statusPoints => ' +10 points';

  @override
  String statusSolvedFull(String points, String note) {
    return 'Congratulations! You solved the problem!$points 🎉$note';
  }

  @override
  String statusSolvedQuiet(String points, String note) {
    return 'Correct! You solved the problem.$points$note';
  }

  @override
  String statusSolvedOff(String points, String note) {
    return 'Correct.$points$note';
  }

  @override
  String get showDifference => 'Show the difference';

  @override
  String get compareNoExpected =>
      'There is no expected output to compare this code with.';

  @override
  String get compareBeforeRun =>
      'When you run your code, your output is compared with the expected output here, line by line.';

  @override
  String get compareStopped =>
      'The program stopped before producing output. The error message is in the Terminal tab.';

  @override
  String get compareMatches => 'Your output matches the expected output.';

  @override
  String get compareExpected => 'Expected';

  @override
  String get compareYours => 'Your output';

  @override
  String get compareExtraLine => '(extra line)';

  @override
  String get compareMissingLine => '(missing line)';

  @override
  String get compareEmptyLine => '(empty line)';

  @override
  String get allOpenSolved => 'You\'ve solved every open problem!';

  @override
  String get allOpenSolvedBody =>
      'New problems unlock as you finish a chapter\'s easy and medium problems. You can look at the full list.';

  @override
  String get nextStepBadge => 'NEXT STEP';

  @override
  String get continueAction => 'Continue';

  @override
  String get start => 'Start';

  @override
  String get chapterProgressShort => 'Chapter progress';

  @override
  String chapterProgressLabel(int done, int total) {
    return 'Chapter progress: $done of $total';
  }

  @override
  String get resumeTitle => 'Pick up where you left off';

  @override
  String get kodaShowUnread => 'Show the Koda panel, new message';

  @override
  String get kodaShow => 'Show the Koda panel';

  @override
  String timerPaused(int minutes) {
    return 'Paused · $minutes min';
  }

  @override
  String timerFocus(int minutes) {
    return 'Focus · $minutes min';
  }

  @override
  String get timerBreakTime => 'Break time';

  @override
  String timerBreak(int minutes) {
    return 'Break · $minutes min';
  }

  @override
  String timerStart(int minutes) {
    return 'Start focus time ($minutes min)';
  }

  @override
  String get timerPause => 'Pause';

  @override
  String timerStartBreak(int minutes) {
    return 'Start the break ($minutes min)';
  }

  @override
  String get timerFinish => 'Finish';

  @override
  String get timerSkipBreak => 'Skip the break';

  @override
  String get timerEndBreak => 'End the break';

  @override
  String get breakOver => 'Break\'s over. Carry on whenever you\'re ready.';

  @override
  String movementReminder(int minutes) {
    return 'You\'ve been working for $minutes minutes. A short break? Get up and move a little.';
  }

  @override
  String get notNow => 'Not now';

  @override
  String get startBreak => 'Start break';

  @override
  String sessionRestored(String when) {
    return 'Your code from last time is back ($when).';
  }

  @override
  String connectionErrorDetail(String error) {
    return 'Connection error: $error';
  }

  @override
  String get hintFailed => 'Couldn\'t get a hint. Try again.';

  @override
  String get codeEditorTitle => 'Code Editor';

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String hintTooltip(String key) {
    return 'Get a hint ($key + Shift + Enter)';
  }

  @override
  String nextHintButton(int level, int max) {
    return 'Next Hint ($level/$max)';
  }

  @override
  String get getHint => 'Get Hint';

  @override
  String runTooltip(String key) {
    return 'Run ($key + Enter)';
  }

  @override
  String get running => 'Running…';

  @override
  String get run => 'Run';

  @override
  String get codeEditorLabel => 'Code editor';

  @override
  String codeEditorHint(String key) {
    return 'Tab to indent, Esc to leave the editor. $key + Enter to run.';
  }

  @override
  String get codeEditorPlaceholder => '// Write your C code here...';

  @override
  String get tabTerminal => 'TERMINAL';

  @override
  String get tabCompare => 'COMPARISON';

  @override
  String get clear => 'Clear';

  @override
  String get terminalIdle => 'Press the Run button...';

  @override
  String get kodaSubtitle => 'C Programming Tutor';

  @override
  String get online => 'Online';

  @override
  String get kodaHide => 'Hide the Koda panel';

  @override
  String get kodaEmpty => 'Run your code or\nask me anything!';

  @override
  String get kodaThinking => 'Koda is thinking…';

  @override
  String hintLevel(int level, int max) {
    return 'Hint $level/$max';
  }

  @override
  String get nextHint => 'Next hint';

  @override
  String get kodaInputHint => 'Ask Koda something…';

  @override
  String get send => 'Send';

  @override
  String get runningShort => 'Running';

  @override
  String breakDialogBody(int work, int rest) {
    return 'You\'ve focused for $work minutes. Get up for $rest minutes, move a little, drink some water. Your code will be waiting here.';
  }

  @override
  String get starterGreeting => 'Hello World!';

  @override
  String get readAloudCodeExample => 'code example';

  @override
  String get progressRingDone => 'done';

  @override
  String get lessonTitle => 'Lesson';

  @override
  String lessonCardOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String lessonCardLabel(int current, int total) {
    return 'Card $current of $total';
  }

  @override
  String lessonGoToCard(int number) {
    return 'Go to card $number';
  }

  @override
  String get lessonPrev => 'Previous';

  @override
  String get lessonNext => 'Next';

  @override
  String get lessonFinish => 'Finish lesson';

  @override
  String get lessonKeysHint =>
      'You can also move between cards with the ← → keys.';

  @override
  String get lessonDoneTitle => 'Lesson complete!';

  @override
  String get lessonDoneBody => 'Now try what you learned in a problem.';

  @override
  String lessonPointsEarned(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points points',
      one: '+1 point',
    );
    return '$_temp0';
  }

  @override
  String get lessonAlreadyDone => 'You finished this lesson before.';

  @override
  String get lessonRestart => 'Start again';

  @override
  String get lessonToProblems => 'Go to the problems';

  @override
  String get lessonFinishedMark => 'Lesson finished';

  @override
  String lessonEditableCode(String key) {
    return 'Editable code. $key + Enter to run, Esc to leave the code field.';
  }

  @override
  String get lessonOutput => 'Output';

  @override
  String get lessonNoOutput => '(The program printed nothing.)';

  @override
  String get lessonInputHint =>
      'The program is waiting for input: type and press Enter';

  @override
  String get lessonStop => 'Stop';

  @override
  String get lessonResetCode => 'Back to the example';

  @override
  String get lessonEdited => 'edited';

  @override
  String get lessonChallengeTitle => 'Your turn';

  @override
  String get lessonChallengePass =>
      'Correct! Your output matches the expected output.';

  @override
  String get lessonCompileProblem =>
      'The code doesn\'t compile yet. The compiler\'s message is below.';

  @override
  String get lessonRunUnavailable =>
      'The code couldn\'t be run right now. Check your connection and try again.';

  @override
  String get predictTitle => 'Predict';

  @override
  String get predictPrompt => 'What will this program print?';

  @override
  String get predictTypeHint => 'Type your guess';

  @override
  String get predictReveal => 'Run it and see';

  @override
  String get predictYourGuess => 'Your guess';

  @override
  String get predictActual => 'Actual output';

  @override
  String get predictRight => 'Your guess was right!';

  @override
  String get predictDifferent =>
      'Your guess was a little different, and that\'s fine. Compare the two side by side.';

  @override
  String get quizTitle => 'Quick question';

  @override
  String get quizRight => 'Correct!';

  @override
  String get quizNotQuite => 'Not quite.';

  @override
  String quizOptionLabel(String option, int number) {
    return '$option. Option $number';
  }

  @override
  String get fillGapTitle => 'Fill the gap';

  @override
  String fillGapBlank(int number) {
    return 'Blank $number';
  }

  @override
  String get fillGapAllRight => 'All correct!';

  @override
  String fillGapSomeRight(int right, int total) {
    return '$right of $total blanks are right. Look again at the marked one.';
  }

  @override
  String get checkAnswer => 'Check';

  @override
  String get showAnswer => 'Show the answer';

  @override
  String get lessonHint => 'Hint';

  @override
  String get lessonNextHint => 'Next hint';

  @override
  String get spotBugTitle => 'Find the bug';

  @override
  String get spotBugPrompt =>
      'Tap the wrong line, or move with the arrow keys and press Enter.';

  @override
  String get spotBugFound => 'You found it!';

  @override
  String get spotBugNotThis => 'This line looks fine. Look at another line.';

  @override
  String spotBugLineLabel(int number, String code) {
    return 'Line $number: $code';
  }

  @override
  String get lessonKodaExplain => 'Explain it differently';

  @override
  String get lessonKodaAsk => 'Ask about this example';

  @override
  String get lessonKodaAskHint => 'Ask Koda something about this card…';

  @override
  String get lessonKodaUnavailable =>
      'Koda can\'t be reached right now. Try again in a moment.';

  @override
  String get reflectTitle => 'In your own words';

  @override
  String get reflectHint => 'Write one or two sentences…';

  @override
  String get reflectSend => 'Show Koda';

  @override
  String get lessonKodaHide => 'Close Koda';

  @override
  String get lessonPracticeTitle => 'Now practise';

  @override
  String lessonRefresher(String card) {
    return 'Refresher: $card';
  }

  @override
  String get lessonRefresherHint =>
      'Opens the lesson card this problem relies on.';

  @override
  String get lessonSimpler => 'Simpler explanation';

  @override
  String get glossaryTitle => 'Glossary';

  @override
  String get glossarySubtitle =>
      'Words that come up often in C, with short explanations.';

  @override
  String get glossarySearch => 'Search terms…';

  @override
  String get glossaryNoMatch => 'No term matches this search.';

  @override
  String get glossaryOpen => 'Open in the glossary';

  @override
  String glossaryTermLabel(String term) {
    return '$term, glossary term';
  }

  @override
  String glossaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terms',
      one: '1 term',
    );
    return '$_temp0';
  }

  @override
  String get pageGlossaryHint => 'Words and short explanations';

  @override
  String get traceTitle => 'Step through';

  @override
  String traceStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String traceStepLabel(int step, int total, int line) {
    return 'Step $step of $total: line $line ran.';
  }

  @override
  String get traceNext => 'Next';

  @override
  String get traceBack => 'Back';

  @override
  String get traceRestart => 'Restart';

  @override
  String get tracePlay => 'Play';

  @override
  String get tracePause => 'Pause';

  @override
  String get traceVariables => 'Variables';

  @override
  String get traceNoVars => 'No variables yet.';

  @override
  String get traceChanged => 'changed';

  @override
  String get traceJump => 'Jump to step';

  @override
  String get traceIntro =>
      'Press Next: each step runs one line and updates the variables and output.';

  @override
  String get memTitle => 'Memory';

  @override
  String get memStack => 'Stack (local variables)';

  @override
  String get memHeap => 'Heap (from malloc)';

  @override
  String get memFreed => 'freed';

  @override
  String memBytes(int n) {
    return '$n bytes';
  }

  @override
  String memPointsTo(String name, String target) {
    return '$name points to $target';
  }

  @override
  String memPointsNull(String name) {
    return '$name points nowhere (NULL)';
  }

  @override
  String get memDangling => 'points to a freed block';

  @override
  String memAddress(String addr) {
    return 'address $addr';
  }

  @override
  String get memEmpty => 'Nothing in memory yet.';

  @override
  String get memShortAddresses =>
      'Addresses are shortened; real ones are longer.';

  @override
  String get lessonLeftTitle => 'Almost there!';

  @override
  String get lessonLeftBody =>
      'To finish the lesson, try each of these once. They don\'t have to be right.';

  @override
  String lessonLeftItem(int card, String title, String task) {
    return '$card. $title: $task';
  }

  @override
  String get lessonTaskRun => 'Run the example';

  @override
  String get lessonTaskChallenge => 'Try the challenge';

  @override
  String get lessonTaskPredict => 'Check your prediction';

  @override
  String get lessonTaskQuiz => 'Answer the question';

  @override
  String get lessonTaskFillGap => 'Fill the gaps';

  @override
  String get lessonTaskSpotBug => 'Find the bug';

  @override
  String get lessonTaskTrace => 'Step through to the end';

  @override
  String get pgPrintfTitle => 'printf bench';

  @override
  String get pgFormat => 'Format';

  @override
  String get pgValue => 'Value';

  @override
  String get pgSpaces =>
      '· means a space; the square brackets show where the output starts and ends.';

  @override
  String get pgRealRun => 'Check with a real run';

  @override
  String get pgRealSame => 'The real program printed the same.';

  @override
  String pgRealDiff(String out) {
    return 'The real program printed something else: $out';
  }

  @override
  String get pgRealUnavailable =>
      'Code can\'t run right now; the app\'s result should still be right.';

  @override
  String get pgNeedInt => 'Type a whole number (for example 42).';

  @override
  String get pgNeedReal => 'Type a number (for example 3.14).';

  @override
  String get pgNeedChar => 'Type a character.';

  @override
  String pgPartWidth(int n) {
    return 'at least $n characters';
  }

  @override
  String get pgPartLeft => 'left-aligned';

  @override
  String get pgPartRight => 'right-aligned';

  @override
  String get pgPartZero => '0 instead of spaces';

  @override
  String get pgPartPlus => 'always shows the sign';

  @override
  String pgPartDecimals(int n) {
    return '$n digits after the point';
  }

  @override
  String pgPartMaxChars(int n) {
    return 'at most $n characters';
  }

  @override
  String get pgPartHex => 'in base 16';

  @override
  String get pgPartOctal => 'in base 8';

  @override
  String get pgPartExp => 'scientific notation';

  @override
  String get pgPartPercent => 'the % sign itself';

  @override
  String get pgLoopTitle => 'Loop sliders';

  @override
  String get pgStart => 'Start';

  @override
  String get pgEnd => 'End';

  @override
  String get pgStep => 'Step';

  @override
  String get pgCondition => 'Condition';

  @override
  String pgLoopRuns(int n) {
    return '$n rounds';
  }

  @override
  String get pgLoopNever =>
      'The condition is false from the start: the loop never runs.';

  @override
  String pgLoopAfter(String name, int value) {
    return 'After the loop, $name = $value';
  }

  @override
  String get pgLoopTooLong =>
      'Stopped after 50 rounds: this loop is very long or never ends.';

  @override
  String pgDecrease(String label) {
    return 'Decrease $label';
  }

  @override
  String pgIncrease(String label) {
    return 'Increase $label';
  }

  @override
  String get pgIfTitle => 'if / else flow';

  @override
  String get pgYes => 'yes';

  @override
  String get pgNo => 'no';

  @override
  String pgIfValue(String name) {
    return 'Value of $name';
  }

  @override
  String pgIfPrints(String name, int value, String result) {
    return 'When $name = $value, the program prints $result.';
  }

  @override
  String get pgPrecTitle => 'Precedence, step by step';

  @override
  String get pgPrecOwn => 'Type your own expression';

  @override
  String get pgPrecInvalid =>
      'I couldn\'t read that expression. You can use numbers, + - * / %, < > <= >= == != and parentheses.';

  @override
  String get pgPrecDivZero => 'Division by zero: in C that\'s an error.';

  @override
  String pgPrecDone(int value) {
    return 'Result: $value';
  }

  @override
  String get pgPrecTree => 'Expression tree';

  @override
  String get pgWhyParens => 'What\'s in parentheses comes first.';

  @override
  String get pgWhyUnary => 'The minus sign applies first.';

  @override
  String get pgWhyMultiply => '* / % come before + and -.';

  @override
  String get pgWhyAdd => '+ and - come before comparisons.';

  @override
  String get pgWhyCompare => '< > <= >= come before == and !=.';

  @override
  String get pgWhyLeft => 'Operations on the same level go left to right.';

  @override
  String get pgStructTitle => 'Struct layout';

  @override
  String get pgStructHint =>
      'Change the order of the fields: how does the padding change?';

  @override
  String pgStructSize(String name, int size) {
    return 'sizeof(struct $name) = $size bytes';
  }

  @override
  String pgStructPadding(int n) {
    return '$n bytes of padding';
  }

  @override
  String get pgStructPaddingLabel => 'padding';

  @override
  String pgStructReal(int size) {
    return 'The real compiler gave the same layout: sizeof = $size.';
  }

  @override
  String get pgStructRealDiff => 'The real compiler gave a different layout.';

  @override
  String pgMoveUp(String name) {
    return 'Move $name up';
  }

  @override
  String pgMoveDown(String name) {
    return 'Move $name down';
  }

  @override
  String pgStructByte(int offset, String owner) {
    return 'byte $offset: $owner';
  }

  @override
  String get traceFiles => 'Files';

  @override
  String get traceFileEmpty => '(empty)';

  @override
  String get parsonsTitle => 'Put the lines in order';

  @override
  String get parsonsIntro =>
      'Drag the lines, or use the arrows, to put them in the right order.';

  @override
  String get parsonsIntroAside => 'Set aside the lines that don\'t belong.';

  @override
  String get parsonsIntroIndent => 'Set the indentation for nested blocks too.';

  @override
  String get parsonsKeys =>
      'Keyboard: Space picks a line up, ↑ ↓ move it, Space puts it down.';

  @override
  String get parsonsAside => 'Set aside';

  @override
  String get parsonsCheck => 'Check the order';

  @override
  String get parsonsRight =>
      'Right order! Run it to see the output if you like.';

  @override
  String get parsonsMissing =>
      'A line is missing: look at the ones you set aside.';

  @override
  String parsonsExtra(String line) {
    return '$line doesn\'t belong in this program.';
  }

  @override
  String parsonsBefore(String a, String b) {
    return 'The line $a should come before $b.';
  }

  @override
  String parsonsIndentWrong(String line) {
    return 'The indentation of $line is wrong.';
  }

  @override
  String get parsonsUp => 'Move up';

  @override
  String get parsonsDown => 'Move down';

  @override
  String get parsonsIndentIn => 'Indent';

  @override
  String get parsonsIndentOut => 'Outdent';

  @override
  String get parsonsSetAside => 'Set aside';

  @override
  String get parsonsPutBack => 'Put back in the program';

  @override
  String parsonsRow(int n, String line) {
    return 'Line $n: $line';
  }

  @override
  String parsonsRowIndent(int n) {
    return 'indent $n';
  }

  @override
  String get parsonsPicked => 'picked up, move with the arrows';

  @override
  String get lessonTaskParsons => 'Put the lines in order';

  @override
  String get parsonsKeysIndent => '← → change the indentation.';

  @override
  String get reviewTitle => 'Review';

  @override
  String get reviewSubtitle =>
      'A few short questions from lessons you\'ve finished. Skipping is always fine.';

  @override
  String reviewReady(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cards are ready to review',
      one: '1 card is ready to review',
    );
    return '$_temp0';
  }

  @override
  String get reviewStart => 'Review';

  @override
  String reviewFrom(String topic, String card) {
    return '$topic · $card';
  }

  @override
  String get reviewSkip => 'Skip';

  @override
  String get reviewDone =>
      'That\'s all for today. These cards will come back in a few days.';

  @override
  String get reviewNothing =>
      'Nothing to review right now. When you finish a lesson, its questions come back here.';

  @override
  String get setReviewDeck => 'Review cards';

  @override
  String get setReviewDeckDesc =>
      'Bring questions from finished lessons back on the dashboard a few days later.';

  @override
  String get errorHelpTitle => 'What might be wrong?';

  @override
  String get errorHelpWarningTitle =>
      'The program ran, but the compiler noticed something';

  @override
  String errorHelpLine(int line) {
    return 'Line $line';
  }

  @override
  String errorHelpOpenCard(String title) {
    return 'Open the lesson: $title';
  }

  @override
  String get errorHelpRawWarnings => 'Compiler warnings';

  @override
  String get mistakesTitle => 'Mistakes notebook';

  @override
  String get mistakesSubtitle =>
      'The places you found tricky collect here, so you can open the topic and look again. Only you can see this notebook.';

  @override
  String get mistakesCodeSection => 'In your code';

  @override
  String get mistakesQuestionsSection => 'Tricky questions';

  @override
  String get mistakesEmpty =>
      'Your notebook is empty for now. When a question is tricky or your code doesn\'t compile, it\'s noted here.';

  @override
  String get mistakesOff =>
      'The mistakes notebook is off, so nothing new is noted. You can turn it on with \"Mistakes notebook\" in Settings.';

  @override
  String get mistakesGotIt => 'Got it';

  @override
  String get mistakesClear => 'Clear the notebook';

  @override
  String get mistakesClearConfirm =>
      'Delete everything in the notebook? This can\'t be undone.';

  @override
  String get mistakesClearYes => 'Clear';

  @override
  String get mistakesInDeck => 'In your review cards';

  @override
  String mistakesSeen(String date) {
    return 'Last: $date';
  }

  @override
  String get mistakesTypeQuiz => 'Question';

  @override
  String get mistakesTypePredict => 'Prediction';

  @override
  String get mistakesTypeFillGap => 'Fill the gaps';

  @override
  String get mistakesTypeSpotBug => 'Spot the bug';

  @override
  String get mistakesTypeChallenge => 'Try it yourself';

  @override
  String get mistakesLink => 'My mistakes notebook';

  @override
  String get setMistakeNotebook => 'Mistakes notebook';

  @override
  String get setMistakeNotebookDesc =>
      'Note your wrong first answers, the tasks you found hard and the compiler errors in your code in a notebook only you can see. Ones that come up often are added to your review cards.';

  @override
  String get insightsAskTitle => 'Help make the lessons better?';

  @override
  String get insightsAskBody =>
      'To find the cards that confuse people, may we count what happens on the cards, anonymously? Only numbers are sent: how often a card is opened, whether the first answer was right or wrong, whether it was skipped, whether \"Explain it differently\" or a hint was used, and roughly how long you stayed on it.';

  @override
  String get insightsAskWhat =>
      'Your name, email, answers, code and who you are are never sent. You can change this any time in Settings.';

  @override
  String get insightsAskYes => 'Yes, share';

  @override
  String get insightsAskNo => 'Don\'t share';

  @override
  String get setShareInsights => 'Anonymous counts for lesson cards';

  @override
  String get setShareInsightsDesc =>
      'Count, anonymously, how often cards are opened, whether the first answer was right or wrong, and whether they were skipped. Who you are, your answers and your code are never sent.';

  @override
  String get insightsChoiceYes => 'Share';

  @override
  String get insightsChoiceNo => 'Don\'t share';

  @override
  String get insightsChoiceAsk => 'Ask me later';

  @override
  String get privacyTitle => 'Privacy notice';

  @override
  String privacyUpdated(String date) {
    return 'Last updated: $date';
  }

  @override
  String get privacyRead => 'Read the privacy notice';

  @override
  String get privacyBeforeSignUp =>
      'Before you sign up: how your data is processed';

  @override
  String get practiceOneMore => 'One more';

  @override
  String practiceVariant(int n, int total) {
    return 'A similar exercise · $n/$total';
  }

  @override
  String get runTimeout => 'Time limit reached (10s)';

  @override
  String get runOutputTooLong => 'Output too long (1 MB limit)';

  @override
  String get traceCantCompile =>
      'The code doesn\'t compile, so it can\'t be stepped through. Press Run first to see the error.';

  @override
  String traceNotSupported(String what, int line) {
    return 'Step-through doesn\'t support `$what` (line $line) yet. You can still run the program.';
  }

  @override
  String traceStopped(String why) {
    return 'The program stopped here: $why';
  }

  @override
  String traceWhyUninitialized(String name) {
    return '`$name` was used before it got a value.';
  }

  @override
  String traceWhyOutOfBounds(String name) {
    return 'It went outside the array `$name`.';
  }

  @override
  String get traceWhyAfterFree =>
      'It used memory that was already given back with `free`.';

  @override
  String traceWhyGone(String name) {
    return '`$name` no longer exists: the block or function it belonged to has ended.';
  }

  @override
  String get traceWhyNull => 'It used a NULL pointer, which points nowhere.';

  @override
  String get traceWhyDivZero => 'Division by zero.';

  @override
  String get traceWhyTooDeep =>
      'Too many calls inside each other; the recursion may never stop.';

  @override
  String traceWhyNoReturn(String name) {
    return '`$name` ended without returning a value.';
  }

  @override
  String traceWhyNoTerminator(String name) {
    return 'The text in `$name` has no `\\0` at its end.';
  }

  @override
  String traceWhyOther(String detail) {
    return 'Something C doesn\'t allow happened ($detail).';
  }

  @override
  String get traceStepLimit =>
      'The trace went on too long and stopped here; the program may be in a loop that never ends.';

  @override
  String get traceNeedsInput =>
      'The program wanted more keyboard input. Step-through uses what you typed in the terminal in the last run: press Run first and type the input.';

  @override
  String get traceNothing =>
      'There\'s nothing to step through in this program.';

  @override
  String traceUsesInput(String input) {
    return 'Using what you typed in the last run as input: $input';
  }

  @override
  String get classesTitle => 'Classes';

  @override
  String get classesSubtitle =>
      'Join a class with the code your teacher gave you and see your assignments here.';

  @override
  String get classesLink => 'My classes';

  @override
  String get classesJoinTitle => 'Join a class';

  @override
  String get classesJoinHint => 'Class code (e.g. K7M2QX)';

  @override
  String get classesJoin => 'Join';

  @override
  String classesJoinedNow(String name) {
    return 'You joined $name.';
  }

  @override
  String get classesNone =>
      'You\'re not in a class yet. If your teacher gave you a code, type it above.';

  @override
  String classesTeacher(String name) {
    return 'Teacher: $name';
  }

  @override
  String get classesAssignments => 'Assignments';

  @override
  String get classesNoAssignments => 'No assignments yet.';

  @override
  String get classesDone => 'Done';

  @override
  String get classesLeave => 'Leave the class';

  @override
  String classesLeaveConfirm(String name) {
    return 'Leave this class ($name)? Your teacher won\'t see your progress any more.';
  }

  @override
  String get classesLeaveYes => 'Leave';

  @override
  String get classesWhatTeacherSees =>
      'Your teacher sees your name, which assignments you finished and how far you got in each lesson. Not your points, your answers or your mistakes notebook. Your classmates don\'t see your name.';

  @override
  String get classesTeaching => 'Classes you teach';

  @override
  String get classesCreateHint => 'Name of the new class (e.g. 9A)';

  @override
  String get classesCreate => 'Create a class';

  @override
  String classesCode(String code) {
    return 'Code: $code';
  }

  @override
  String classesCounts(int members, int assignments) {
    return 'Learners: $members · Assignments: $assignments';
  }

  @override
  String classShareCode(String code) {
    return 'Give your learners this code: $code';
  }

  @override
  String get classCopy => 'Copy the code';

  @override
  String get classCopied => 'Code copied.';

  @override
  String get classEditAssignments => 'Edit assignments';

  @override
  String get classSave => 'Save';

  @override
  String get classSaved => 'Assignments saved.';

  @override
  String get classLessons => 'Lessons';

  @override
  String get classProblems => 'Problems';

  @override
  String get classStudents => 'Learners';

  @override
  String get classNoStudents =>
      'Nobody has joined yet. Share the code with your learners.';

  @override
  String get classUnnamed => '(no name)';

  @override
  String get classRemove => 'Remove from the class';

  @override
  String classRemoveConfirm(String name) {
    return 'Remove this learner from the class? ($name)';
  }

  @override
  String get classRemoveYes => 'Remove';

  @override
  String get classHowFar => 'How far they got in the lessons';

  @override
  String classCardReached(int card, int n, int total) {
    return 'Card $card: $n/$total';
  }

  @override
  String classFinished(int n, int total) {
    return 'Finished: $n/$total';
  }

  @override
  String classProblemStats(int done, int started, int total) {
    return 'Finished $done · working on it $started · of $total';
  }

  @override
  String get classNothingAssigned =>
      'You haven\'t assigned anything yet. Pick lessons and problems with \"Edit assignments\".';

  @override
  String get classDelete => 'Delete the class';

  @override
  String get classDeleteConfirm =>
      'Delete the class? Learners leave it; their progress stays in their own accounts.';

  @override
  String get classDeleteYes => 'Delete';

  @override
  String get classErrBadCode => 'No class has this code.';

  @override
  String get classErrNotTeacher => 'Creating classes needs a teacher account.';

  @override
  String get classErrOwn => 'You can\'t join your own class as a learner.';

  @override
  String get classErrFull => 'This class is full.';

  @override
  String get classErrTooManyJoined => 'You can be in at most 10 classes.';

  @override
  String get classErrTooManyClasses => 'You can create at most 20 classes.';

  @override
  String get classErrBadName => 'Give the class a name of 1–60 characters.';

  @override
  String get classErrTooMany => 'Wait a little and try again.';

  @override
  String get classErrGeneric => 'Something went wrong. Try again.';
}
