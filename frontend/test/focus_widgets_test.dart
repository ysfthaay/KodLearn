import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/problems.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/focus_widgets.dart';
import 'package:frontend/l10n/app_localizations.dart';

Widget _host(Widget child) {
  final controller = PreferencesController()..setForTest(AppPreferences.defaults);
  return MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,home: PreferencesScope(controller: controller, child: Scaffold(body: Center(child: child))));
}

void main() {
  testWidgets('next step card shows the problem and starts it', (tester) async {
    var started = false;
    await tester.pumpWidget(_host(NextStepCard(
      problem: findProblemById('5'),
      hasDraft: false,
      onStart: () => started = true,
    )));
    expect(find.text('SIRADAKİ ADIM'), findsOneWidget);
    expect(find.text('Dikdörtgen Çevresi'), findsOneWidget);
    expect(find.text('Zor'), findsOneWidget);
    await tester.tap(find.text('Başla'));
    expect(started, isTrue);
  });

  testWidgets('next step card says "Devam et" when a draft exists', (tester) async {
    await tester.pumpWidget(_host(NextStepCard(problem: findProblemById('1'), hasDraft: true, onStart: () {})));
    expect(find.text('Devam et'), findsOneWidget);
  });

  testWidgets('all solved: a calm "all done" message, no button', (tester) async {
    await tester.pumpWidget(_host(const NextStepCard(problem: null, hasDraft: false, onStart: null)));
    expect(find.text('Açık olan tüm problemleri çözdün!'), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('timer chip offers only the actions that make sense', (tester) async {
    final actions = <String>[];
    Future<void> openMenu(FocusTimerView view) async {
      await tester.pumpWidget(_host(FocusTimerChip(timer: view, onAction: actions.add)));
      await tester.tap(find.byType(FocusTimerChip));
      await tester.pumpAndSettle();
    }

    await openMenu(const FocusTimerView(phase: 'idle', paused: false, minutesLeft: 0, workMinutes: 25, restMinutes: 5));
    expect(find.text('Odak · 25 dk'), findsOneWidget);
    expect(find.text('Odak süresini başlat (25 dk)'), findsOneWidget);
    expect(find.text('Duraklat'), findsNothing);
    await tester.tap(find.text('Odak süresini başlat (25 dk)'));
    await tester.pumpAndSettle();
    expect(actions, ['start']);

    await openMenu(const FocusTimerView(phase: 'workDone', paused: false, minutesLeft: 0, workMinutes: 25, restMinutes: 5));
    expect(find.text('Mola zamanı'), findsOneWidget);
    expect(find.text('Molaya başla (5 dk)'), findsOneWidget);
    expect(find.text('Molayı atla'), findsOneWidget);
  });

  testWidgets('Koda button announces unread messages', (tester) async {
    await tester.pumpWidget(_host(KodaToggleButton(unread: true, onTap: () {})));
    expect(find.bySemanticsLabel('Koda panelini göster, yeni mesaj var'), findsOneWidget);
  });

  testWidgets('next step fills its panel (no floating card) and shows chapter progress', (tester) async {
    final controller = PreferencesController()..setForTest(AppPreferences.defaults);
    await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: controller,
        child: Scaffold(
          body: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: 700,
              child: Column(children: [
                NextStepCard(
                  problem: findProblemById('8'),
                  hasDraft: true,
                  onStart: () {},
                  chapterDone: 2,
                  chapterTotal: 5,
                ),
              ]),
            ),
          ),
        ),
      ),
    ));
    expect(tester.getSize(find.byType(NextStepCard)).width, 700);
    expect(find.text('Bölüm ilerlemesi'), findsOneWidget);
    expect(find.text('2/5'), findsOneWidget);
  });
}
