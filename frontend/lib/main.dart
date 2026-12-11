import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'pages/login_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/editor_page.dart';
import 'pages/profile_page.dart';
import 'pages/context_page.dart';
import 'pages/classes_page.dart';
import 'pages/mistakes_page.dart';
import 'pages/privacy_page.dart';
import 'pages/review_page.dart';
import 'pages/settings_page.dart';
import 'pages/glossary_page.dart';
import 'data/content_translation.dart';
import 'l10n/languages.dart';
import 'state/preferences.dart';
import 'state/reading_font.dart';
import 'theme/kod_palette.dart';
import 'widgets/command_palette.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Load the learner's accessibility settings before the first frame so
  // nothing animates or renders at the wrong size first.
  await appPreferences.init();
  runApp(const KodLearnApp());
}

// Short fade that uses easeOut so the new page's container is fully on screen
// before its children start their staggered fade-in. That gives the
// "Apple-style" effect: zero layout shift, then content streams in.
CustomTransitionPage<T> _fadePage<T>(GoRouterState state, Widget child) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 180),
    reverseTransitionDuration: const Duration(milliseconds: 140),
    transitionsBuilder: (context, animation, _, c) {
      // Reduced motion: the new page simply replaces the old one.
      if (MediaQuery.disableAnimationsOf(context)) return c;
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(opacity: curved, child: c);
    },
  );
}

final _router = GoRouter(
  redirect: (context, state) {
    final user = FirebaseAuth.instance.currentUser;
    final loggedIn = user != null;
    final path = state.matchedLocation;
    final atLogin = path == '/';
    final needsVerify = loggedIn && !user.emailVerified;

    // The information notice (KVKK) can be read by anyone, before signing up.
    if (path == '/privacy') return null;

    // Not signed in → only the login screen is reachable.
    if (!loggedIn) return atLogin ? null : '/';

    // Signed in, but email unverified → route to /. The login page now
    // renders the verify-email card as an overlay on top of itself, so
    // we don't need a separate /verify route anymore.
    if (needsVerify) return atLogin ? null : '/';

    // Signed in & verified → push them off the login screen.
    if (atLogin) return '/dashboard';
    return null;
  },
  routes: [
    GoRoute(path: '/',          pageBuilder: (c, s) => _fadePage(s, const LoginPage())),
    GoRoute(path: '/dashboard', pageBuilder: (c, s) => _fadePage(s, const DashboardPage())),
    GoRoute(path: '/editor',    pageBuilder: (c, s) => _fadePage(s, const EditorPage())),
    GoRoute(path: '/profile',   pageBuilder: (c, s) => _fadePage(s, const ProfilePage())),
    GoRoute(path: '/settings',  pageBuilder: (c, s) => _fadePage(s, const SettingsPage())),
    GoRoute(path: '/review',    pageBuilder: (c, s) => _fadePage(s, const ReviewPage())),
    GoRoute(path: '/mistakes',  pageBuilder: (c, s) => _fadePage(s, const MistakesPage())),
    GoRoute(path: '/classes',   pageBuilder: (c, s) => _fadePage(s, const ClassesPage())),
    GoRoute(
      path: '/classes/:id',
      pageBuilder: (c, s) => _fadePage(s, ClassPage(classId: s.pathParameters['id'] ?? '')),
    ),
    GoRoute(path: '/privacy',   pageBuilder: (c, s) => _fadePage(s, const PrivacyPage())),
    GoRoute(
      path: '/glossary',
      pageBuilder: (c, s) => _fadePage(s, GlossaryPage(term: s.uri.queryParameters['term'])),
    ),
    GoRoute(
      path: '/context/:topicId',
      pageBuilder: (c, s) => _fadePage(
        s,
        ContextPage(
          topicId: s.pathParameters['topicId'] ?? '',
          card: int.tryParse(s.uri.queryParameters['card'] ?? ''),
        ),
      ),
    ),
  ],
);

class KodLearnApp extends StatelessWidget {
  const KodLearnApp({super.key});

  // Theme reflects the reading settings (Lexend once loaded, taller body
  // lines with relaxed spacing) and the light/dark palette. Text with its
  // own explicit height keeps it; reading surfaces use readingHeight.
  ThemeData _theme(AppPreferences prefs, KodPalette palette) {
    if (prefs.readingFont) ReadingFont.ensureLoaded();
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: palette.accent, brightness: palette.brightness),
      useMaterial3: true,
      scaffoldBackgroundColor: palette.bg,
      dialogTheme: DialogThemeData(backgroundColor: palette.surface),
      fontFamily: prefs.readingFont && ReadingFont.loaded.value ? ReadingFont.family : null,
    );
    if (!prefs.relaxedLineSpacing) return base;
    final t = base.textTheme;
    return base.copyWith(
      textTheme: t.copyWith(
        bodyLarge: t.bodyLarge?.copyWith(height: 1.75),
        bodyMedium: t.bodyMedium?.copyWith(height: 1.75),
        bodySmall: t.bodySmall?.copyWith(height: 1.75),
      ),
    );
  }

  ThemeMode _themeMode(AppPreferences prefs) => switch (prefs.theme) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([appPreferences, ReadingFont.loaded]),
      builder: (context, _) => _buildApp(appPreferences.prefs),
    );
  }

  Widget _buildApp(AppPreferences prefs) {
    return MaterialApp.router(
      title: 'KodLearn',
      debugShowCheckedModeBanner: false,
      theme: _theme(prefs, KodPalette.light),
      darkTheme: _theme(prefs, KodPalette.dark),
      themeMode: _themeMode(prefs),
      // Language: the learner's choice, or the browser's language when it is
      // one of ours, else Turkish (the first supported locale).
      locale: localeForPreference(prefs.language),
      supportedLocales: kSupportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: _router,
      // Wraps every routed page:
      //  - PreferencesScope: accessibility settings for the whole tree.
      //  - Text size: the learner's scale on top of the browser's own.
      //  - Reduced motion: written into MediaQuery.disableAnimations, so
      //    any widget can check MediaQuery.disableAnimationsOf(context).
      //  - Calm visuals: softer, less saturated colors app-wide.
      //  - GlobalShortcuts: Cmd/Ctrl+K opens the command palette anywhere.
      builder: (context, child) => PreferencesScope(
        controller: appPreferences,
        child: _PaletteSwitch(builder: (context) => _ContentLanguageSwitch(builder: (context) {
          final mq = MediaQuery.of(context);
          final p = PreferencesScope.of(context);
          Widget app = MediaQuery(
            data: mq.copyWith(
              textScaler: TextScaler.linear(mq.textScaler.scale(1) * p.textScale),
              disableAnimations:
                  PreferencesScope.effectiveReduceMotion(p, mq.disableAnimations),
            ),
            child: GlobalShortcuts(child: child ?? const SizedBox.shrink()),
          );
          if (p.calmVisuals) {
            app = ColorFiltered(colorFilter: _kCalmColorFilter, child: app);
          }
          return app;
        })),
      ),
    );
  }
}

// Keeps 60% of the original saturation. Colors stay recognisable (green
// still means correct, red still means error) but the bright orange glow
// and syntax colors calm down. Standard luminance weights (Rec. 709).
const double _kCalmSaturation = 0.6;
const ColorFilter _kCalmColorFilter = ColorFilter.matrix(<double>[
  0.2126 + 0.7874 * _kCalmSaturation, 0.7152 - 0.7152 * _kCalmSaturation, 0.0722 - 0.0722 * _kCalmSaturation, 0, 0,
  0.2126 - 0.2126 * _kCalmSaturation, 0.7152 + 0.2848 * _kCalmSaturation, 0.0722 - 0.0722 * _kCalmSaturation, 0, 0,
  0.2126 - 0.2126 * _kCalmSaturation, 0.7152 - 0.7152 * _kCalmSaturation, 0.0722 + 0.9278 * _kCalmSaturation, 0, 0,
  0, 0, 0, 1, 0,
]);

/// Keeps the global [kod] palette in step with the theme Flutter resolved
/// (the learner's choice, or the device's light/dark mode). When it flips,
/// every widget below rebuilds with the new colours, state intact.
class _PaletteSwitch extends StatelessWidget {
  final WidgetBuilder builder;
  const _PaletteSwitch({required this.builder});

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).brightness == Brightness.dark ? KodPalette.dark : KodPalette.light;
    if (!identical(palette, kod)) {
      kod = palette;
      rebuildAllChildren(context);
    }
    return builder(context);
  }
}

/// Keeps the course content (problem titles, chapters, steps) in the
/// language Flutter resolved. When it changes, every widget below rebuilds
/// with the translated content, state intact.
class _ContentLanguageSwitch extends StatelessWidget {
  final WidgetBuilder builder;
  const _ContentLanguageSwitch({required this.builder});

  @override
  Widget build(BuildContext context) {
    final language = Localizations.localeOf(context).languageCode;
    if (language != contentLanguage) {
      contentLanguage = language;
      rebuildAllChildren(context);
    }
    return builder(context);
  }
}
