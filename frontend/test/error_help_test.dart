// Compiler error help in the app (docs/next-steps-plan.md, Phase 1).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/data/error_help.dart';
import 'package:frontend/data/l10n/error_help_tr.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/services/code_runner.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/error_help_panel.dart';
import 'package:frontend/widgets/lesson_player.dart';
import 'package:go_router/go_router.dart';

import 'lesson_runnable_test.dart' show pumpBlock;

final _turkishOnly = RegExp('[ğışĞİŞ]');

Future<GoRouter> pumpPanel(WidgetTester tester, List<ErrorHelp> items,
    {String lang = 'tr', Size size = const Size(1000, 900), double scale = 1, String? warnings}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  contentLanguage = lang;
  addTearDown(() => contentLanguage = 'tr');
  final router = GoRouter(routes: [
    GoRoute(
      path: '/',
      builder: (_, _) => Scaffold(
        backgroundColor: const Color(0xFF1A1A1A),
        body: SingleChildScrollView(child: ErrorHelpPanel(items: items, warnings: warnings)),
      ),
    ),
    GoRoute(path: '/context/:topicId', builder: (_, s) => Text('lesson ${s.pathParameters['topicId']} card ${s.uri.queryParameters['card']}')),
  ]);
  await tester.pumpWidget(MaterialApp.router(
    routerConfig: router,
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, child) => PreferencesScope(
      controller: PreferencesController(),
      child: MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)), child: child!),
    ),
  ));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  test('every kind has a text in every language and links a card that exists', () {
    for (final lang in ['tr', 'en', 'de']) {
      for (final kind in kErrorHelpTr.keys) {
        final text = errorHelpText(ErrorHelp(kind: kind, values: const {'name': 'x', 'header': 'stdio.h'}), lang);
        expect(text, isNotNull, reason: '$kind in $lang');
        expect(lessonFor(text!.topicId, lang)?.cards.elementAtOrNull(text.card), isNotNull, reason: '$kind in $lang');
        expect('${text.title} ${text.text}', isNot(contains(RegExp(r'\{\w+\}'))), reason: '$kind in $lang: a placeholder is left');
      }
    }
  });

  test('the name and header from the server are filled in; unknown kinds are skipped', () {
    final text = errorHelpText(const ErrorHelp(kind: 'missing-include', values: {'name': 'sqrt', 'header': 'math.h'}), 'en')!;
    expect(text.title, '`sqrt` needs `#include <math.h>`');
    expect(errorHelpText(const ErrorHelp(kind: 'from-a-newer-server'), 'en'), isNull);
  });

  test('help items are read from the server message, ignoring bad ones', () {
    final items = ErrorHelp.listFromJson([
      {'kind': 'undeclared', 'line': 5, 'name': 'total'},
      {'kind': 'assign-in-condition', 'line': 3, 'warning': true},
      {'line': 2},
      'junk',
    ]);
    expect(items.map((i) => (i.kind, i.line, i.values['name'], i.warning)), [
      ('undeclared', 5, 'total', false),
      ('assign-in-condition', 3, null, true),
    ]);
  });

  testWidgets('the panel shows the line, the explanation and a link to the card', (tester) async {
    final router = await pumpPanel(tester, const [ErrorHelp(kind: 'missing-semicolon', line: 4)], lang: 'en');
    expect(find.text('What might be wrong?'), findsOneWidget);
    expect(find.textContaining('Line 4 · '), findsOneWidget);
    final card = lessonFor('ch1-t1', 'en')!.cards[7].title;
    await tester.tap(find.text('Open the lesson: $card'));
    await tester.pumpAndSettle();
    expect(router.state.uri.toString(), '/context/ch1-t1?card=7');
  });

  testWidgets('warnings get a calmer title; unexplained warnings are shown as they are', (tester) async {
    await pumpPanel(tester, const [ErrorHelp(kind: 'uninitialized', line: 5, warning: true, values: {'name': 'n'})], lang: 'en');
    expect(find.text('The program ran, but the compiler noticed something'), findsOneWidget);
    await pumpPanel(tester, const [], lang: 'en', warnings: "main.c:3:1: warning: something new");
    expect(find.text('main.c:3:1: warning: something new'), findsOneWidget);
  });

  for (final lang in ['tr', 'en', 'de']) {
    testWidgets('$lang, phone with large text: every kind fits', (tester) async {
      await pumpPanel(
        tester,
        [for (final kind in kErrorHelpTr.keys) ErrorHelp(kind: kind, line: 12, values: const {'name': 'toplam_puan', 'header': 'string.h'})],
        lang: lang,
        size: const Size(360, 3000),
        scale: 1.3,
      );
      expect(tester.takeException(), isNull);
      if (lang != 'tr') {
        final texts = [for (final t in tester.widgetList<RichText>(find.byType(RichText))) t.text.toPlainText()];
        expect(texts.where(_turkishOnly.hasMatch), isEmpty);
      }
    });
  }

  testWidgets('runnable lesson code shows the help under a compile error', (tester) async {
    await pumpBlock(tester, (_) => [
          const RunHelp([ErrorHelp(kind: 'missing-semicolon', line: 4)]),
          const RunError('main.c:4:24: error: expected \';\' after expression'),
          const RunDone(1),
        ]);
    await tester.tap(find.text('Çalıştır'));
    await tester.pumpAndSettle();
    expect(find.text('Ne olmuş olabilir?'), findsOneWidget);
    expect(find.textContaining('Bir `;` eksik olabilir'), findsNothing, reason: 'backticks become code, not text');
    expect(find.textContaining('Satır 4 · '), findsOneWidget);
  });

  testWidgets('a link into the open lesson moves it to the linked card', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final lesson = lessonFor('ch1-t1', 'tr')!;
    int? linked = 2;
    late StateSetter relink;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('tr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: PreferencesController(),
        child: StatefulBuilder(builder: (context, setState) {
          relink = setState;
          return Scaffold(
            body: SingleChildScrollView(
              child: LessonPlayer(topicId: 'ch1-t1', lesson: lesson, initialCard: 2, linkedCard: linked),
            ),
          );
        }),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text(lesson.cards[2].title), findsOneWidget);
    // The learner moves on, then the error help links card 8 of this lesson.
    await tester.tap(find.text('Sonraki'));
    await tester.pumpAndSettle();
    expect(find.text(lesson.cards[3].title), findsOneWidget);
    relink(() => linked = 7);
    await tester.pumpAndSettle();
    expect(find.text(lesson.cards[7].title), findsOneWidget);
  });
}
