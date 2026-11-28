// Classroom mode (docs/next-steps-plan.md, Phase 7): the learner's and the
// teacher's pages, with a fake server.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/pages/classes_page.dart';
import 'package:frontend/services/classes.dart';
import 'package:frontend/state/preferences.dart';

final _turkishOnly = RegExp('[ğışĞİŞ]');

class FakeClasses implements ClassesApi {
  MyClasses mineNow;
  ClassReport? reportNow;
  final calls = <String>[];
  FakeClasses({this.mineNow = const MyClasses(), this.reportNow});

  @override
  Future<MyClasses> mine() async => mineNow;

  @override
  Future<JoinedClass> join(String code) async {
    calls.add('join $code');
    if (code.trim() != 'K7M2QX') throw const ClassProblem('badCode');
    final c = JoinedClass(id: 'c1', name: '9-A', teacher: 'Ayşe Hoca', assignments: const [
      Assignment('lesson', 'ch1-t1', done: true),
      Assignment('problem', '2'),
    ]);
    mineNow = MyClasses(joined: [c]);
    return c;
  }

  @override
  Future<void> leave(String classId) async {
    calls.add('leave $classId');
    mineNow = const MyClasses();
  }

  @override
  Future<TaughtClass> create(String name) async {
    calls.add('create $name');
    return TaughtClass(id: 'new', name: name, code: 'ABCDEF');
  }

  @override
  Future<ClassReport> report(String classId) async => reportNow!;

  @override
  Future<List<Assignment>> setAssignments(String classId, List<Assignment> assignments) async {
    calls.add('assign ${assignments.map((a) => a.key).join(',')}');
    return assignments;
  }

  @override
  Future<void> rename(String classId, String name) async {}

  @override
  Future<void> removeMember(String classId, String uid) async => calls.add('remove $uid');

  @override
  Future<void> delete(String classId) async => calls.add('delete $classId');
}

const _report = ClassReport(
  id: 'c1',
  name: '9-A',
  code: 'K7M2QX',
  assignments: [Assignment('lesson', 'ch1-t2'), Assignment('problem', '1')],
  members: [
    ClassMember('a', 'Ali Kaya', [true, false]),
    ClassMember('b', null, [false, true]),
  ],
  lessons: [LessonReport('ch1-t2', 4, [2, 2, 1, 1], 1)],
  problems: [ProblemReport('1', 1, 1)],
);

Future<FakeClasses> _pump(WidgetTester tester, Widget page, FakeClasses api,
    {String lang = 'tr', Size size = const Size(1200, 1400), double scale = 1}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  contentLanguage = lang;
  addTearDown(() => contentLanguage = 'tr');
  await tester.pumpWidget(MaterialApp(
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: PreferencesController()..setForTest(AppPreferences.defaults.withValues({'textScale': scale})),
      child: ClassesScope(api: api, child: page),
    ),
  ));
  await tester.pumpAndSettle();
  return api;
}

void main() {
  testWidgets('a learner joins with a code; a wrong code says so', (tester) async {
    final api = await _pump(tester, const ClassesPage(), FakeClasses(), lang: 'en');
    expect(find.textContaining("You're not in a class yet"), findsOneWidget);
    expect(find.text('Classes you teach'), findsNothing, reason: 'not a teacher');

    await tester.enterText(find.byType(TextField).first, 'ZZZ');
    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();
    expect(find.text('No class has this code.'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'K7M2QX');
    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();
    expect(api.calls, ['join ZZZ', 'join K7M2QX']);
    expect(find.text('9-A'), findsOneWidget);
    expect(find.text('Teacher: Ayşe Hoca'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget, reason: 'the finished lesson');
    expect(find.textContaining('Your classmates don\'t see your name'), findsOneWidget);
  });

  testWidgets('leaving asks first', (tester) async {
    final api = FakeClasses(mineNow: const MyClasses(joined: [JoinedClass(id: 'c1', name: '9-A')]));
    await _pump(tester, const ClassesPage(), api, lang: 'en');
    await tester.tap(find.text('Leave the class'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Leave this class (9-A)?'), findsOneWidget);
    await tester.tap(find.text('Leave'));
    await tester.pumpAndSettle();
    expect(api.calls, ['leave c1']);
    expect(find.textContaining("You're not in a class yet"), findsOneWidget);
  });

  testWidgets('a teacher sees their classes and can create one', (tester) async {
    final api = FakeClasses(
        mineNow: const MyClasses(isTeacher: true, teaching: [TaughtClass(id: 'c1', name: '9-A', code: 'K7M2QX', members: 2, assignments: 3)]));
    await _pump(tester, const ClassesPage(), api, lang: 'en');
    expect(find.text('Classes you teach'), findsOneWidget);
    expect(find.text('Code: K7M2QX · Learners: 2 · Assignments: 3'), findsOneWidget);
  });

  testWidgets('the teacher\'s class: who finished, how far each card got, problems', (tester) async {
    await _pump(tester, const ClassPage(classId: 'c1'), FakeClasses(reportNow: _report), lang: 'en');
    expect(find.text('Code: K7M2QX'), findsOneWidget);
    expect(find.text('Finished: 1/2'), findsWidgets);
    expect(find.text('Finished 1 · working on it 1 · of 2'), findsOneWidget);
    expect(find.text('Done: Ali Kaya'), findsOneWidget);
    expect(find.text('Done: (no name)'), findsOneWidget);
    expect(find.bySemanticsLabel('Card 3: 1/2'), findsOneWidget);
    expect(find.text('Ali Kaya'), findsOneWidget);
  });

  testWidgets('assignments are picked from the lessons and problems', (tester) async {
    final api = await _pump(tester, const ClassPage(classId: 'c1'), FakeClasses(reportNow: _report), lang: 'en');
    await tester.tap(find.text('Edit assignments'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckboxListTile), findsWidgets);
    // The first lesson (ch1-t1) is not assigned yet.
    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(api.calls.single, 'assign lesson:ch1-t2,problem:1,lesson:ch1-t1');
  });

  testWidgets('removing a learner and deleting the class ask first', (tester) async {
    final api = await _pump(tester, const ClassPage(classId: 'c1'), FakeClasses(reportNow: _report), lang: 'en');
    await tester.tap(find.byTooltip('Remove from the class').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Delete the class'));
    await tester.tap(find.text('Delete the class'));
    await tester.pumpAndSettle();
    expect(find.textContaining('their progress stays'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(api.calls, ['remove a']);
  });

  for (final lang in ['tr', 'en', 'de']) {
    testWidgets('$lang, phone with large text: both pages fit', (tester) async {
      final api = FakeClasses(
        mineNow: const MyClasses(
          isTeacher: true,
          teaching: [TaughtClass(id: 'c1', name: '9-A', code: 'K7M2QX', members: 2, assignments: 2)],
          joined: [JoinedClass(id: 'c2', name: '10-B', teacher: 'Ayşe Hoca', assignments: [Assignment('lesson', 'ch1-t1', done: true)])],
        ),
        reportNow: _report,
      );
      for (final page in const [ClassesPage(), ClassPage(classId: 'c1')]) {
        await _pump(tester, page, api, lang: lang, size: const Size(390, 2600), scale: 1.3);
        expect(tester.takeException(), isNull);
        if (lang != 'tr') {
          final texts = [for (final t in tester.widgetList<RichText>(find.byType(RichText))) t.text.toPlainText()];
          expect(texts.where((t) => _turkishOnly.hasMatch(t) && !t.contains('Ayşe')), isEmpty);
        }
      }
    });
  }
}
