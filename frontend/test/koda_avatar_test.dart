// Koda: the avatar, the living figure and the chat panel
// (tool/koda/koda.py renders the images).
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/koda_avatar.dart';
import 'package:frontend/widgets/koda_dock.dart';
import 'package:frontend/widgets/koda_panel.dart';
import 'package:frontend/widgets/koda_stage.dart';
import 'package:frontend/widgets/read_aloud.dart';

Widget _app(Widget child, {bool calm = false}) => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: PreferencesScope(
        controller: PreferencesController()..setForTest(AppPreferences.defaults.withValues({'reduceMotion': calm ? 'on' : 'off'})),
        child: Scaffold(body: SizedBox(width: 320, height: 700, child: child)),
      ),
    );

class _Host extends StatefulWidget {
  final bool calm;
  const _Host({this.calm = false});
  @override
  State<_Host> createState() => HostState();
}

class HostState extends State<_Host> {
  final lines = <KodaLine>[];
  var thinking = false;
  final input = TextEditingController();
  final scroll = ScrollController();
  var sent = 0;

  void add(KodaLine l) => setState(() => lines.add(l));

  @override
  Widget build(BuildContext context) => KodaPanel(
        lines: List.of(lines),
        thinking: thinking,
        mood: KodaMood.neutral,
        input: input,
        scroll: scroll,
        onSend: () => sent++,
        onHide: () {},
      );
}

KodaStage _stage(WidgetTester tester) => tester.widget<KodaStage>(find.byType(KodaStage));

void main() {
  test('every face and every stage frame is in the bundle', () async {
    for (final mood in KodaMood.values) {
      expect((await rootBundle.load(KodaAvatar.asset(mood))).lengthInBytes, greaterThan(1000), reason: mood.name);
    }
    final frames = KodaStage.frames.toList();
    expect(frames, hasLength(10));
    for (final f in frames) {
      expect((await rootBundle.load(f)).lengthInBytes, greaterThan(1000), reason: f);
    }
  });

  testWidgets('the avatar shows the mood\'s face and adds nothing for screen readers', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(const MaterialApp(home: Row(children: [KodaAvatar(mood: KodaMood.thinking), Text('Koda')])));
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/koda/koda_face_thinking.png');
    expect(find.bySemanticsLabel(RegExp('koda')), findsNothing);
    handle.dispose();
  });

  testWidgets('Koda says hello, writing it out while talking', (tester) async {
    await tester.pumpWidget(_app(const _Host()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_stage(tester).talking, isTrue);
    expect(find.text('Run your code or\nask me anything!'), findsNothing, reason: 'still being written');
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Run your code or\nask me anything!'), findsOneWidget);
    expect(_stage(tester).talking, isFalse);
  });

  testWidgets('a new answer is written out in the bubble; the learner\'s line appears at once', (tester) async {
    await tester.pumpWidget(_app(const _Host()));
    await tester.pump(const Duration(seconds: 3));
    final host = tester.state<HostState>(find.byType(_Host));
    host.add(const KodaLine(fromLearner: true, text: 'Why 3?'));
    await tester.pump();
    expect(find.text('Why 3?'), findsOneWidget);
    expect(_stage(tester).talking, isFalse);

    host.thinking = true;
    host.add(const KodaLine(fromLearner: true, text: 'Hello?'));
    await tester.pump();
    expect(find.text('Koda is thinking'), findsOneWidget);

    host.thinking = false;
    host.add(const KodaLine(fromLearner: false, text: 'Because 7 / 2 drops the part after the point.', hintLabel: 'Hint 1 of 4', footer: Text('next hint')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(_stage(tester).talking, isTrue);
    expect(find.text('next hint'), findsNothing, reason: 'the footer waits until Koda has finished');
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Because 7 / 2 drops the part after the point.'), findsOneWidget);
    expect(find.text('Hint 1 of 4'), findsOneWidget);
    expect(find.text('next hint'), findsOneWidget);
    expect(_stage(tester).talking, isFalse);
  });

  testWidgets('everything Koda says can be read aloud, the greeting too, once it is written', (tester) async {
    await tester.pumpWidget(_app(const _Host()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(ReadAloudButton), findsNothing, reason: 'not while writing');
    await tester.pump(const Duration(seconds: 3));
    expect(tester.widget<ReadAloudButton>(find.byType(ReadAloudButton)).text, 'Run your code or\nask me anything!');
    final host = tester.state<HostState>(find.byType(_Host));
    host.add(const KodaLine(fromLearner: true, text: 'Why?'));
    host.add(const KodaLine(fromLearner: false, text: 'Because.'));
    await tester.pump(); // the frame that starts writing
    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(ReadAloudButton), findsOneWidget, reason: 'the greeting is gone; the learner\'s line has none');
    expect(tester.widget<ReadAloudButton>(find.byType(ReadAloudButton)).text, 'Because.');
  });

  testWidgets('with reduced motion everything shows at once and Koda stands still', (tester) async {
    await tester.pumpWidget(_app(const _Host(calm: true), calm: true));
    await tester.pump();
    expect(find.text('Run your code or\nask me anything!'), findsOneWidget);
    expect(_stage(tester).talking, isFalse);
    expect(find.descendant(of: find.byType(KodaStage), matching: find.byType(Transform)), findsNothing);
  });

  testWidgets('sending goes through the input and the button', (tester) async {
    await tester.pumpWidget(_app(const _Host()));
    await tester.pump(const Duration(seconds: 3));
    await tester.enterText(find.byType(TextField), 'hi');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.tap(find.byTooltip('Send').evaluate().isEmpty ? find.byIcon(Icons.send_rounded) : find.byTooltip('Send'));
    expect(tester.state<HostState>(find.byType(_Host)).sent, 2);
  });

  testWidgets('tucking Koda away: the panel shrinks into a bubble, and the bubble brings it back', (tester) async {
    await tester.pumpWidget(_app(const _DockHost()));
    final host = tester.state<DockHostState>(find.byType(_DockHost));
    expect(tester.getSize(find.byType(KodaPanelSlot)).width, 220);
    expect(find.byType(KodaAvatar), findsNothing, reason: 'no bubble while the panel is open');

    host.dock.forward();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.getSize(find.byType(KodaPanelSlot)).width, inExclusiveRange(0, 220), reason: 'shrinking');
    await tester.pumpAndSettle();
    expect(find.text('panel'), findsNothing);
    expect(find.bySemanticsLabel('Show the Koda panel, new message'), findsOneWidget);
    await tester.tap(find.byType(KodaAvatar));
    expect(host.opened, 1);

    host.dock.reverse();
    await tester.pumpAndSettle();
    expect(find.text('panel'), findsOneWidget);
    expect(find.byType(KodaAvatar), findsNothing);
  });
}

class _DockHost extends StatefulWidget {
  const _DockHost();
  @override
  State<_DockHost> createState() => DockHostState();
}

class DockHostState extends State<_DockHost> with SingleTickerProviderStateMixin {
  late final dock = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  var opened = 0;

  @override
  void dispose() {
    dock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(children: [
        Row(children: [
          const Expanded(child: SizedBox()),
          KodaPanelSlot(tucked: dock, width: 200, margin: const EdgeInsets.all(10), child: const SizedBox(height: 300, child: Text('panel'))),
        ]),
        Positioned(right: 0, bottom: 0, child: KodaBubble(tucked: dock, mood: KodaMood.neutral, unread: true, onTap: () => opened++)),
      ]);
}
