import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/services/lesson_koda.dart';
import 'package:frontend/state/preferences.dart';
import 'package:frontend/widgets/lesson_player.dart';

const _lesson = Lesson(cards: [
  LessonCard(title: 'Değişken', blocks: [
    TextBlock('Bir **değişken** bir kutudur.'),
    CodeBlock('int yas = 20;'),
  ]),
  LessonCard(title: 'Sadece metin', blocks: [TextBlock('Metin.')]),
  LessonCard(title: 'Kendi cümlenle', blocks: [ReflectBlock('Değişken nedir?')]),
]);

Future<List<LessonKodaRequest>> pumpLesson(WidgetTester tester, {String? Function(LessonKodaRequest)? reply}) async {
  final requests = <LessonKodaRequest>[];
  tester.view.physicalSize = const Size(1100, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('tr'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PreferencesScope(
      controller: PreferencesController(),
      child: MediaQuery(
        data: const MediaQueryData(size: Size(1100, 1400), disableAnimations: true),
        child: LessonKodaScope(
          call: (r) async {
            requests.add(r);
            return reply == null ? 'Koda cevabı' : reply(r);
          },
          child: const Scaffold(body: SingleChildScrollView(child: LessonPlayer(topicId: 'ch1-t3', lesson: _lesson))),
        ),
      ),
    ),
  ));
  return requests;
}

void main() {
  testWidgets('"Explain it differently" sends the card and shows the reply', (tester) async {
    final requests = await pumpLesson(tester, reply: (_) => 'Şöyle düşün:\n\n```c\nint kutu = 5;\n```');
    await tester.tap(find.text('Farklı anlat'));
    await tester.pumpAndSettle();
    expect(requests.single.mode, 'explain');
    expect(requests.single.topicId, 'ch1-t3');
    expect(requests.single.cardTitle, 'Değişken');
    expect(requests.single.cardText, contains('int yas = 20;'));
    expect(requests.single.cardText, contains('Bir değişken bir kutudur.'));
    expect(find.text('Şöyle düşün:'), findsOneWidget);
    expect(find.byType(LessonCode), findsNWidgets(2), reason: 'the reply\'s code block renders as code');
  });

  testWidgets('asking about the example keeps the conversation', (tester) async {
    final requests = await pumpLesson(tester);
    await tester.tap(find.text('Bu örneği sor'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Neden int?');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(requests.last.mode, 'ask');
    expect(requests.last.question, 'Neden int?');
    expect(find.text('Koda cevabı'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Peki float?');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(requests.last.history.map((t) => t.text), ['Neden int?', 'Koda cevabı']);
  });

  testWidgets('cards without code offer only "explain"', (tester) async {
    await pumpLesson(tester);
    await tester.tap(find.text('Sonraki'));
    await tester.pumpAndSettle();
    expect(find.text('Farklı anlat'), findsOneWidget);
    expect(find.text('Bu örneği sor'), findsNothing);
  });

  testWidgets('Koda unreachable: a calm message', (tester) async {
    await pumpLesson(tester, reply: (_) => null);
    await tester.tap(find.text('Farklı anlat'));
    await tester.pumpAndSettle();
    expect(find.text("Koda'ya şu an ulaşılamıyor. Biraz sonra tekrar dene."), findsOneWidget);
  });

  testWidgets('the conversation survives leaving the card', (tester) async {
    await pumpLesson(tester);
    await tester.tap(find.text('Farklı anlat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sonraki'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Önceki'));
    await tester.pumpAndSettle();
    expect(find.text('Koda cevabı'), findsOneWidget);
  });

  testWidgets('"In your own words" sends the answer for friendly feedback', (tester) async {
    final requests = await pumpLesson(tester, reply: (_) => 'Güzel! Kutu benzetmesi doğru.');
    await tester.tap(find.bySemanticsLabel('3. karta git'));
    await tester.pumpAndSettle();
    expect(find.text('Değişken nedir?'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Değer tutan bir kutu.');
    await tester.tap(find.text("Koda'ya göster"));
    await tester.pumpAndSettle();
    expect(requests.single.mode, 'check');
    expect(requests.single.prompt, 'Değişken nedir?');
    expect(requests.single.answer, 'Değer tutan bir kutu.');
    expect(find.text('Güzel! Kutu benzetmesi doğru.'), findsOneWidget);
  });
}
