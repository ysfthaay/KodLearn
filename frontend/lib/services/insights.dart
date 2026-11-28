import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

import '../state/preferences.dart';
import 'api.dart';

/// Card insights (docs/next-steps-plan.md, Phase 3): anonymous counts of
/// what happens on each lesson card, so the confusing ones can be found and
/// improved. Only sent after the learner said yes (`shareInsights`); the
/// server stores no user id, only lesson, card, event, language and day.
///
/// Events: opened · right / wrong (first answer) · skipped (left without
/// trying its exercises) · explain / ask (Koda) · hint · t10 / t30 / t120 /
/// tlong (time on the card).
class InsightsReporter {
  final Future<void> Function(List<Map<String, Object>> items) send;
  final Duration delay;
  InsightsReporter({required this.send, this.delay = const Duration(seconds: 20)});

  final _counts = <(String, int, String), int>{};
  Timer? _timer;

  void count(String topicId, int card, String event) {
    final key = (topicId, card, event);
    _counts[key] = (_counts[key] ?? 0) + 1;
    _timer ??= Timer(delay, flush);
  }

  /// Sends what's waiting, as one small batch.
  Future<void> flush() async {
    _timer?.cancel();
    _timer = null;
    if (_counts.isEmpty) return;
    final items = [
      for (final MapEntry(key: (topicId, card, event), value: n) in _counts.entries)
        {'topicId': topicId, 'card': card, 'event': event, 'n': n},
    ];
    _counts.clear();
    try {
      await send(items);
    } catch (e) {
      debugPrint('Insights not sent: $e'); // counts are optional; never retried
    }
  }
}

Future<void> _post(List<Map<String, Object>> items) async {
  await http.post(apiUri('/lesson/events'), headers: await authHeaders(), body: jsonEncode({'items': items}));
}

/// Which reporter to use (tests swap it), like CodeRunnerScope.
class InsightsScope extends InheritedWidget {
  final InsightsReporter reporter;
  const InsightsScope({super.key, required this.reporter, required super.child});

  static final InsightsReporter _default = InsightsReporter(send: _post);

  static InsightsReporter of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<InsightsScope>()?.reporter ?? _default;

  @override
  bool updateShouldNotify(InsightsScope oldWidget) => false;
}

/// Puts a lesson card around its blocks, so anything on it (Koda, hints)
/// can count an event with [CardInsights.note].
class CardInsights extends InheritedWidget {
  final String topicId;
  final int card;
  const CardInsights({super.key, required this.topicId, required this.card, required super.child});

  /// Counts [event] for the card around [context], if the learner agreed.
  static void note(BuildContext context, String event) {
    final card = context.getInheritedWidgetOfExactType<CardInsights>();
    if (card == null) return;
    noteFor(context, card.topicId, card.card, event);
  }

  static void noteFor(BuildContext context, String topicId, int card, String event) {
    if (PreferencesScope.of(context).shareInsights != 'yes') return;
    InsightsScope.of(context).count(topicId, card, event);
  }

  @override
  bool updateShouldNotify(CardInsights oldWidget) => topicId != oldWidget.topicId || card != oldWidget.card;
}

/// Time on a card, in coarse buckets (never the exact time).
String timeBucket(Duration d) => switch (d.inSeconds) {
      < 10 => 't10',
      < 30 => 't30',
      < 120 => 't120',
      _ => 'tlong',
    };
