import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

import '../state/preferences.dart';
import 'api.dart';

/// One message in a lesson chat with Koda.
class KodaTurn {
  final bool fromLearner;
  final String text;
  const KodaTurn({required this.fromLearner, required this.text});
}

/// What the app asks Koda about a lesson card (docs/lessons-plan.md, Phase 4).
class LessonKodaRequest {
  final String topicId;
  final String mode; // explain | ask | check
  final String cardTitle;
  final String cardText;
  final String question;
  final String answer;
  final String prompt;
  final List<KodaTurn> history;
  const LessonKodaRequest({
    required this.topicId,
    required this.mode,
    required this.cardTitle,
    required this.cardText,
    this.question = '',
    this.answer = '',
    this.prompt = '',
    this.history = const [],
  });
}

typedef LessonKodaCall = Future<String?> Function(LessonKodaRequest request);

/// Asks the server; null when Koda can't be reached. Busy or other errors
/// come back as the server's own (translated) message.
Future<String?> askLessonKoda(LessonKodaRequest r) async {
  try {
    final response = await http.post(
      apiUri('/lesson/koda'),
      headers: await authHeaders(),
      body: jsonEncode({
        'topicId': r.topicId,
        'mode': r.mode,
        'cardTitle': r.cardTitle,
        'cardText': r.cardText,
        'question': r.question,
        'answer': r.answer,
        'prompt': r.prompt,
        'history': [
          for (final t in r.history) {'role': t.fromLearner ? 'user' : 'assistant', 'content': t.text},
        ],
        'style': appPreferences.prefs.kodaStyle,
      }),
    );
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['response'] ?? data['error']) as String?;
  } catch (e) {
    debugPrint('Lesson Koda failed: $e');
    return null;
  }
}

/// Lets tests swap the call.
class LessonKodaScope extends InheritedWidget {
  final LessonKodaCall call;
  const LessonKodaScope({super.key, required this.call, required super.child});

  static LessonKodaCall of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<LessonKodaScope>()?.call ?? askLessonKoda;

  @override
  bool updateShouldNotify(LessonKodaScope oldWidget) => false;
}
