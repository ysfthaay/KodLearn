import '../data/lessons.dart';

/// The review deck (docs/lessons-plan.md, Phase 10): quiz, predict and
/// fill-the-gap blocks of finished lessons come back after 1, 3, 7 and then
/// 14 days. A right answer moves a card along; a wrong one brings it back
/// tomorrow; skipping changes nothing. No counters, no overdue warnings.
const kReviewIntervals = [1, 3, 7, 14];

/// At most this many cards in one sitting.
const kReviewPerSession = 5;

/// A card's place in the deck: how many right answers in a row (capped at
/// the last interval) and the day it's due.
class ReviewEntry {
  final int streak;
  final DateTime due;
  const ReviewEntry(this.streak, this.due);

  /// Stored small on the user doc: {"s": 1, "d": "2026-11-29"}.
  Map<String, Object> toMap() => {'s': streak, 'd': _day(due)};

  static ReviewEntry? fromMap(Object? raw) {
    if (raw is! Map) return null;
    final s = raw['s'], d = raw['d'];
    final due = d is String ? DateTime.tryParse(d) : null;
    if (s is! num || due == null) return null;
    return ReviewEntry(s.toInt().clamp(0, kReviewIntervals.length - 1), due);
  }
}

String _day(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// After an answer: right moves along the intervals, wrong starts over.
ReviewEntry nextEntry(ReviewEntry? old, {required bool right, required DateTime today}) {
  final day = _dateOnly(today);
  if (!right) return ReviewEntry(0, day.add(const Duration(days: 1)));
  final streak = old?.streak ?? 0;
  return ReviewEntry((streak + 1).clamp(0, kReviewIntervals.length - 1), day.add(Duration(days: kReviewIntervals[streak])));
}

/// One reviewable block.
class ReviewItem {
  final String id;
  final String topicId;
  final int card;
  final LessonCard lessonCard;
  final LessonBlock block;
  const ReviewItem({required this.id, required this.topicId, required this.card, required this.lessonCard, required this.block});
}

bool isReviewable(LessonBlock b) => b is QuizBlock || b is PredictBlock || b is FillGapBlock;

/// Every reviewable block of the finished lessons, in the content language.
List<ReviewItem> reviewItems(Iterable<String> finishedTopics, {Lesson? Function(String topicId) lessonOf = lessonFor}) => [
  for (final topic in finishedTopics)
    if (lessonOf(topic) case final lesson?)
      for (final (c, card) in lesson.cards.indexed)
        for (final (b, block) in card.blocks.indexed)
          if (isReviewable(block)) ReviewItem(id: '${topic}_${c}_$b', topicId: topic, card: c, lessonCard: card, block: block),
];

/// What's due today: cards seen before whose day has come (earliest first),
/// then new ones in lesson order; at most [kReviewPerSession].
List<ReviewItem> dueItems(List<ReviewItem> items, Map<String, ReviewEntry> deck, DateTime today) {
  final day = _dateOnly(today);
  final seen = items.where((i) => deck[i.id] != null && !deck[i.id]!.due.isAfter(day)).toList()
    ..sort((a, b) => deck[a.id]!.due.compareTo(deck[b.id]!.due));
  final fresh = items.where((i) => deck[i.id] == null);
  return [...seen, ...fresh].take(kReviewPerSession).toList();
}

/// The deck as stored on the user doc (`reviewDeck`), ignoring bad entries.
Map<String, ReviewEntry> parseDeck(Object? raw) => {
  if (raw is Map)
    for (final e in raw.entries)
      if (e.key is String && ReviewEntry.fromMap(e.value) != null) e.key as String: ReviewEntry.fromMap(e.value)!,
};

/// The block a review shows (Phase 4 of docs/next-steps-plan.md): the
/// original the first time, then, when it has verified variations, a
/// different one at each later review, so a card doesn't repeat word for
/// word. Picked from the due day, so it stays the same within a day.
LessonBlock reviewVariant(ReviewItem item, ReviewEntry? entry, List<LessonBlock> variations) {
  if (entry == null || variations.isEmpty) return item.block;
  final all = [item.block, ...variations];
  return all[entry.due.difference(DateTime(2020)).inDays % all.length];
}

/// The block index in a review item's id (`<topic>_<card>_<block>`).
int reviewBlockIndex(ReviewItem item) => int.parse(item.id.split('_').last);

