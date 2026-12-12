import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/problem_steps.dart';
import 'package:frontend/data/problems.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/editor_clarity.dart';
import 'package:frontend/l10n/app_localizations.dart';

Widget _host(Widget child, {AppPreferences prefs = AppPreferences.defaults}) {
  final controller = PreferencesController()..setForTest(prefs);
  return MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: controller,
      child: Scaffold(body: Column(children: [child])),
    ),
  );
}

RunStatusBar _bar(RunPhase phase, [RunOutcome? outcome, int errorLine = 0]) => RunStatusBar(
      phase: phase,
      outcome: outcome,
      hasProblem: true,
      errorLine: errorLine,
      onShowComparison: () {},
      onShowTerminal: () {},
    );

// A problem graded with test cases: test 1 passed, test 2 failed, test 3 is
// hidden and failed.
const _testsFailed = RunOutcome(
  status: 'SUCCESS',
  accuracy: 33,
  gradeCheck: 'tests',
  expectedOutput: '7\n',
  output: '12\n',
  tests: [
    TestCaseResult(hidden: false, passed: true, input: '5 7\n', expected: '12\n', actual: '12\n'),
    TestCaseResult(hidden: false, passed: false, input: '-3 10\n', expected: '7\n', actual: '12\n'),
    TestCaseResult(hidden: true, passed: false),
  ],
);

const _wrong = RunOutcome(
  status: 'SUCCESS',
  accuracy: 80,
  gradeCheck: 'similarity',
  expectedOutput: 'Cevre: 22\n',
  output: 'Cevre:22\n',
);

void main() {
  testWidgets('a wrong answer says where it is wrong and offers the comparison', (tester) async {
    await tester.pumpWidget(_host(_bar(RunPhase.graded, _wrong)));
    expect(find.text('Neredeyse! 1. satırda fark var. 7. karakterde boşluk eksik.'), findsOneWidget);
    expect(find.text('Farkı göster'), findsOneWidget);
  });

  testWidgets('compile errors point at the line, gently', (tester) async {
    await tester.pumpWidget(_host(_bar(RunPhase.graded, const RunOutcome(status: 'COMPILE_ERROR', accuracy: 0), 4)));
    expect(find.text('Kod henüz derlenmiyor. 4. satıra bak. Derleyicinin mesajı terminalde.'), findsOneWidget);
    // No red for a normal setback.
    final text = tester.widget<Text>(find.textContaining('Kod henüz derlenmiyor'));
    expect(text.style!.color, isNot(const Color(0xFFEF4444)));
  });

  testWidgets('empty output is named', (tester) async {
    const empty = RunOutcome(status: 'SUCCESS', accuracy: 0, expectedOutput: '12\n', output: '');
    await tester.pumpWidget(_host(_bar(RunPhase.graded, empty)));
    expect(find.textContaining('Programın hiçbir şey yazdırmadı.'), findsOneWidget);
  });

  testWidgets('a pass explains a lenient grade and follows the celebration setting', (tester) async {
    const pass = RunOutcome(
        status: 'SUCCESS', accuracy: 95, gradeCheck: 'contains', expectedOutput: '12\n', output: 'Sonuç: 12\n',
        newlyCompleted: true);
    await tester.pumpWidget(_host(_bar(RunPhase.graded, pass),
        prefs: AppPreferences.defaults.withValue('celebration', 'quiet')));
    expect(
        find.text('Doğru! Problemi tamamladın. +10 puan Beklenen çıktı, yazdırdıklarının içinde bulundu.'),
        findsOneWidget);
  });

  testWidgets('the status line keeps the same height in every state (no layout shift)', (tester) async {
    final heights = <double>{};
    for (final (phase, outcome) in [
      (RunPhase.idle, null),
      (RunPhase.running, null),
      (RunPhase.grading, null),
      (RunPhase.gradeFailed, null),
      (RunPhase.graded, _wrong),
      (RunPhase.graded, const RunOutcome(status: 'RUNTIME_ERROR', accuracy: 0)),
    ]) {
      await tester.pumpWidget(_host(_bar(phase, outcome)));
      heights.add(tester.getSize(find.byType(RunStatusBar)).height);
    }
    expect(heights, hasLength(1));
  });

  testWidgets('comparison table marks the wrong line and shows spaces', (tester) async {
    await tester.pumpWidget(_host(const SizedBox(
      height: 300,
      child: ComparisonView(expectedOutput: 'Cevre: 22\n', outcome: _wrong),
    )));
    expect(find.text('Cevre:·22'), findsOneWidget); // expected, spaces visible
    expect(find.text('Cevre:22'), findsOneWidget); // actual
    expect(find.byIcon(Icons.close_rounded), findsOneWidget);
  });

  testWidgets('before running, the comparison tab explains itself', (tester) async {
    await tester.pumpWidget(_host(const SizedBox(
      height: 300,
      child: ComparisonView(expectedOutput: '12\n', outcome: null),
    )));
    expect(find.textContaining('satır satır karşılaştırılır'), findsOneWidget);
  });

  testWidgets('task card shows the expected output and can be hidden', (tester) async {
    var expanded = true;
    await tester.pumpWidget(_host(StatefulBuilder(
      builder: (context, setState) => TaskCard(
        description: 'Kenarları 4 ve 7 olan dikdörtgenin çevresini "Cevre: 22" şeklinde yazdır.',
        expectedOutput: 'Cevre: 22\n',
        fallbackSummary: '',
        loading: false,
        expanded: expanded,
        onToggle: () => setState(() => expanded = !expanded),
      ),
    )));
    expect(find.text('Cevre: 22'), findsOneWidget);
    await tester.tap(find.text('Gizle'));
    await tester.pump();
    expect(find.text('Cevre: 22'), findsNothing);
    expect(find.text('Göster'), findsOneWidget);
  });

  test('every problem has 3-5 reviewed steps', () {
    for (final p in kProblems) {
      final steps = kProblemSteps[p.id];
      expect(steps, isNotNull, reason: p.id);
      expect(steps!.length, inInclusiveRange(3, 5), reason: p.id);
    }
    expect(kProblemSteps.values.fold<int>(0, (a, s) => a + s.length), 111);
  });

  testWidgets('checklist: ticking steps fills the progress and code is plain text for readers', (tester) async {
    final done = <int>{};
    await tester.pumpWidget(_host(StatefulBuilder(
      builder: (context, setState) => SingleChildScrollView(
        child: TaskCard(
          description: 'Görev',
          expectedOutput: '12\n',
          fallbackSummary: '',
          loading: false,
          expanded: true,
          onToggle: () {},
          steps: kProblemSteps['2'],
          stepsDone: done,
          onToggleStep: (i) => setState(() => done.contains(i) ? done.remove(i) : done.add(i)),
        ),
      ),
    )));
    expect(find.text('0/4 adım'), findsOneWidget);
    expect(find.text('0/4'), findsOneWidget); // header badge
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(find.text('1/4 adım'), findsOneWidget);
    // Later steps may sit below the cap, inside the card's own scroll.
    for (final i in [1, 2, 3]) {
      await tester.ensureVisible(find.byType(Checkbox).at(i));
      await tester.tap(find.byType(Checkbox).at(i));
      await tester.pump();
    }
    expect(find.text('Tüm adımlar tamam'), findsOneWidget);
    // The backticks are styling only; the step reads as normal text.
    expect(find.textContaining('İki int değişken tanımla', findRichText: true), findsOneWidget);
  });

  testWidgets('no checklist when the setting is off', (tester) async {
    await tester.pumpWidget(_host(TaskCard(
      description: 'Görev',
      expectedOutput: '12\n',
      fallbackSummary: '',
      loading: false,
      expanded: true,
      onToggle: () {},
    )));
    expect(find.byType(Checkbox), findsNothing);
    expect(find.text('Adımlar'), findsNothing);
  });

  Future<void> pumpCard(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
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
            child: TaskCard(
              description: findProblemById('8')!.summary,
              // Problem 8: ten lines of expected output — the tall case.
              expectedOutput: List.generate(10, (i) => '5 x ${i + 1} = ${5 * (i + 1)}').join('\n'),
              fallbackSummary: '',
              loading: false,
              expanded: true,
              onToggle: () {},
              steps: kProblemSteps['8'],
              maxBodyHeight: 200,
            ),
          ),
        ),
      ),
    ));
  }

  testWidgets('wide: task and steps side by side, body capped (no squeezed editor)', (tester) async {
    await pumpCard(tester, 1300);
    expect(tester.takeException(), isNull);
    final expected = tester.getRect(find.text('Beklenen çıktı'));
    final steps = tester.getRect(find.text('Adımlar'));
    expect(steps.left, greaterThan(expected.right)); // steps to the right
    expect((steps.top - expected.top).abs(), lessThan(80)); // same band
    // Header (~52) + capped body (200) + padding: the card stays short.
    expect(tester.getSize(find.byType(TaskCard)).height, lessThan(290));
  });

  testWidgets('narrow: task and steps stacked, still capped', (tester) async {
    await pumpCard(tester, 500);
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(TaskCard)).height, lessThan(290));
  });

  Future<void> pumpSide(WidgetTester tester, {required bool expanded, double height = 600}) async {
    tester.view.physicalSize = Size(1400, height);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final controller = PreferencesController()..setForTest(AppPreferences.defaults);
    var toggled = false;
    await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: controller,
        child: Scaffold(
          body: Row(children: [
            const Expanded(child: SizedBox()),
            SizedBox(
              width: expanded ? 340 : 56,
              child: TaskCard(
                side: true,
                description: findProblemById('8')!.summary,
                expectedOutput: List.generate(10, (i) => '5 x ${i + 1} = ${5 * (i + 1)}').join('\n'),
                fallbackSummary: '',
                loading: false,
                expanded: expanded,
                onToggle: () => toggled = true,
                steps: kProblemSteps['8'],
                stepsDone: const {0},
              ),
            ),
          ]),
        ),
      ),
    ));
    if (!expanded) {
      await tester.tap(find.byType(TaskCard));
      expect(toggled, isTrue);
    }
  }

  testWidgets('side panel fills its column and scrolls long content (short window)', (tester) async {
    await pumpSide(tester, expanded: true, height: 420);
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(TaskCard)).height, 420); // fills the column
    // Task, expected output and steps are stacked in one scrolling column.
    final expected = tester.getRect(find.text('Beklenen çıktı'));
    final steps = tester.getRect(find.text('Adımlar'));
    expect(steps.top, greaterThan(expected.bottom));
  });

  testWidgets('hidden side panel is a slim tab that reopens it', (tester) async {
    await pumpSide(tester, expanded: false);
    expect(tester.takeException(), isNull);
    expect(find.text('1/3'), findsOneWidget);
    expect(find.bySemanticsLabel('Görevi göster, 1/3 adım'), findsOneWidget);
  });

  testWidgets('test problems: the task card shows examples and how many tests are hidden', (tester) async {
    await tester.pumpWidget(_host(SingleChildScrollView(
      child: TaskCard(
        description: 'Görev',
        expectedOutput: '12\n',
        fallbackSummary: '',
        loading: false,
        expanded: true,
        onToggle: () {},
        examples: const [TestExample('5 7\n', '12\n'), TestExample('-3 10\n', '7\n')],
        hiddenTests: 3,
      ),
    )));
    expect(tester.takeException(), isNull);
    expect(find.text('Örnekler'), findsOneWidget);
    expect(find.text('Beklenen çıktı'), findsNothing);
    expect(find.text('5 7'), findsOneWidget);
    expect(find.text('-3 10'), findsOneWidget);
    expect(find.text('Kodun ayrıca 3 gizli testle denenecek.'), findsOneWidget);
  });

  testWidgets('test problems: the status bar counts tests and the comparison lists them', (tester) async {
    await tester.pumpWidget(_host(_bar(RunPhase.graded, _testsFailed)));
    expect(find.text('1/3 test geçti. Hangi testlerin geçmediğine bak.'), findsOneWidget);
    expect(find.text('Farkı göster'), findsOneWidget);

    await tester.pumpWidget(_host(const SizedBox(
      height: 400,
      child: ComparisonView(expectedOutput: '12\n', outcome: _testsFailed),
    )));
    expect(tester.takeException(), isNull);
    expect(find.text('Testler: 1/3 geçti'), findsOneWidget);
    expect(find.text('Test 2'), findsOneWidget);
    expect(find.text('-3 10'), findsWidgets); // table row (and the comparison title)
    expect(find.text('Gizli test 3'), findsOneWidget);
    expect(find.text('Geçti'), findsOneWidget);
    expect(find.text('Geçmedi'), findsNWidgets(2));
    // The comparison below is for the first visible test that failed.
    expect(find.text('Test 2 (girdi: -3 10) karşılaştırması:'), findsOneWidget);
  });

  testWidgets('test problems: same output for every input is called out, not counted', (tester) async {
    const constant = RunOutcome(
      status: 'SUCCESS',
      accuracy: 0,
      gradeCheck: 'constant',
      expectedOutput: '7\n',
      output: '12\n',
      readsInput: false,
      tests: [
        TestCaseResult(hidden: false, passed: false, coincidental: true, input: '5 7\n', expected: '12\n', actual: '12\n'),
        TestCaseResult(hidden: false, passed: false, input: '-3 10\n', expected: '7\n', actual: '12\n'),
        TestCaseResult(hidden: true, passed: false),
      ],
    );
    await tester.pumpWidget(_host(_bar(RunPhase.graded, constant)));
    expect(find.text('Kodunda klavyeden okuma yok (örneğin scanf): program her girdide aynı sonucu verdi (12).'),
        findsOneWidget);

    await tester.pumpWidget(_host(const SizedBox(
      height: 500,
      child: ComparisonView(expectedOutput: '12\n', outcome: constant),
    )));
    expect(tester.takeException(), isNull);
    expect(find.text('Hesaplaman doğru olabilir, ama kodunda klavyeden okuma yok (örneğin scanf).'), findsOneWidget);
    expect(find.textContaining('her girdide aynı sonucu verdi (12)'), findsOneWidget);
    expect(find.text('Testler: 0/3 geçti'), findsOneWidget);
    expect(find.text('Girdiyi kullanmıyor'), findsOneWidget);
    expect(find.text('Geçti'), findsNothing);
  });
}
