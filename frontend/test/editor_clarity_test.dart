import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/editor_clarity.dart';

Widget _host(Widget child, {AppPreferences prefs = AppPreferences.defaults}) {
  final controller = PreferencesController()..setForTest(prefs);
  return MaterialApp(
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
}
