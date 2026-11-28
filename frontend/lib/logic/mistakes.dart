import '../data/error_help.dart';
import '../data/l10n/error_help_tr.dart';
import '../data/lessons.dart';
import 'review_deck.dart';

/// The mistakes notebook ("Hata defteri", docs/next-steps-plan.md, Phase 2):
/// the learner's own mistakes, stored small on their user doc (`mistakes`)
/// and never shown to anyone else.
///
/// Two kinds of entry:
///   card:<topic>_<card>_<block>  a wrong first answer (quiz, predict,
///                                fill the gap, spot the bug), or a challenge
///                                that took three runs without passing
///   err:<kind>                   a compile error or warning kind
///                                (Phase 1), with how often it came up

/// How many entries the notebook keeps; the oldest go first.
const kMistakesMax = 250;

/// An error kind this many times adds its lesson card to the review deck.
const kErrorKindToDeck = 3;

/// What a card entry was about.
enum MistakeType { quiz, predict, fillGap, spotBug, challenge, error }

class MistakeEntry {
  final MistakeType type;

  /// Times it happened (only counted for error kinds; 1 for cards).
  final int count;
  final DateTime day;

  /// For error kinds: the name and header from the last message.
  final String? name;
  final String? header;

  const MistakeEntry(this.type, this.day, {this.count = 1, this.name, this.header});

  /// Stored small: {"t": "error", "c": 3, "d": "2026-11-28", "n": "toplam"}.
  Map<String, Object> toMap() => {
        't': type.name,
        if (type == MistakeType.error) 'c': count,
        'd': dayKey(day),
        'n': ?name,
        'h': ?header,
      };

  static MistakeEntry? fromMap(Object? raw) {
    if (raw is! Map) return null;
    final type = MistakeType.values.where((t) => t.name == raw['t']).firstOrNull;
    final day = raw['d'] is String ? DateTime.tryParse(raw['d'] as String) : null;
    if (type == null || day == null) return null;
    final c = raw['c'];
    return MistakeEntry(
      type,
      day,
      count: c is num ? c.toInt().clamp(1, 1 << 30) : 1,
      name: raw['n'] is String ? raw['n'] as String : null,
      header: raw['h'] is String ? raw['h'] as String : null,
    );
  }
}

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String cardMistakeId(String topicId, int card, int block) => 'card:${topicId}_${card}_$block';
String errorMistakeId(String kind) => 'err:$kind';

/// `card:ch1-t3_7_0` → (ch1-t3, 7, 0); null for anything else.
({String topicId, int card, int block})? parseCardMistakeId(String id) {
  final m = RegExp(r'^card:(.+)_(\d+)_(\d+)$').firstMatch(id);
  if (m == null) return null;
  return (topicId: m[1]!, card: int.parse(m[2]!), block: int.parse(m[3]!));
}

/// The notebook as stored (`mistakes`), ignoring bad entries.
Map<String, MistakeEntry> parseMistakes(Object? raw) => {
      if (raw is Map)
        for (final e in raw.entries)
          if (e.key is String && (e.key as String).contains(':'))
            if (MistakeEntry.fromMap(e.value) case final entry?) e.key as String: entry,
    };

/// What a new mistake does to the stored entry.
MistakeEntry recordedEntry(MistakeEntry? old, MistakeType type, DateTime today, {String? name, String? header}) =>
    MistakeEntry(
      type,
      DateTime(today.year, today.month, today.day),
      count: type == MistakeType.error ? (old?.count ?? 0) + 1 : 1,
      name: name ?? old?.name,
      header: header ?? old?.header,
    );

/// Entries to drop so a new one fits: the oldest first.
List<String> oldestBeyond(Map<String, MistakeEntry> mistakes, {int max = kMistakesMax}) {
  if (mistakes.length < max) return const [];
  final byAge = mistakes.entries.toList()..sort((a, b) => a.value.day.compareTo(b.value.day));
  return [for (final e in byAge.take(mistakes.length - max + 1)) e.key];
}

/// The card an error kind links to (the same in every language).
({String topicId, int card})? errorKindCard(String kind) {
  final t = kErrorHelpTr[kind];
  return t == null ? null : (topicId: t.topicId, card: t.card);
}

/// Review items the notebook adds to the deck: questions answered wrongly
/// (even in lessons not finished yet), and the questions on the card of an
/// error kind that came up [kErrorKindToDeck] times. Cards without a quiz,
/// prediction or gap to fill have nothing to add; the notebook still lists
/// them.
List<ReviewItem> mistakeReviewItems(Map<String, MistakeEntry> mistakes,
    {Lesson? Function(String topicId) lessonOf = lessonFor}) {
  final cards = <(String, int)>{};
  final entries = mistakes.entries.toList()..sort((a, b) => b.value.day.compareTo(a.value.day));
  for (final e in entries) {
    if (parseCardMistakeId(e.key) case final c?) {
      cards.add((c.topicId, c.card));
    } else if (e.value.type == MistakeType.error && e.value.count >= kErrorKindToDeck) {
      if (errorKindCard(e.key.substring(4)) case final c?) cards.add((c.topicId, c.card));
    }
  }
  return [
    for (final (topic, c) in cards)
      if (lessonOf(topic)?.cards.elementAtOrNull(c) case final card?)
        for (final (b, block) in card.blocks.indexed)
          if (isReviewable(block)) ReviewItem(id: '${topic}_${c}_$b', topicId: topic, card: c, lessonCard: card, block: block),
  ];
}

/// Everything the review deck can draw from: the notebook's items first,
/// then the finished lessons' (each card once).
List<ReviewItem> deckItems(Iterable<String> finishedTopics, Map<String, MistakeEntry> mistakes) {
  final seen = <String>{};
  return [
    for (final item in [...mistakeReviewItems(mistakes), ...reviewItems(finishedTopics)])
      if (seen.add(item.id)) item,
  ];
}

/// The type of a lesson block for the notebook, or null if it isn't noted.
MistakeType? mistakeTypeOf(LessonBlock block) => switch (block) {
      QuizBlock() => MistakeType.quiz,
      PredictBlock() => MistakeType.predict,
      FillGapBlock() => MistakeType.fillGap,
      SpotBugBlock() => MistakeType.spotBug,
      ChallengeBlock() => MistakeType.challenge,
      _ => null,
    };

/// Help items from one run, as notebook entries: each kind once.
Iterable<ErrorHelp> distinctKinds(List<ErrorHelp> items) {
  final seen = <String>{};
  return items.where((h) => seen.add(h.kind));
}
