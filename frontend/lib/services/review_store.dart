import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../logic/review_deck.dart';

/// Where the review deck lives: the learner's own user doc (`reviewDeck`,
/// decision 3: only which cards and when they're due, never shown to
/// anyone). The finished lessons come from `completedLessons`, which only
/// the server writes.
abstract class ReviewStore {
  Future<({List<String> finished, Map<String, ReviewEntry> deck})> load();
  Future<void> save(String id, ReviewEntry entry);
}

/// When a lesson is finished, its cards join the deck, due tomorrow ("comes
/// back after 1 day"). Cards already in the deck keep their place.
Future<void> addLessonToReviewDeck(ReviewStore store, String topicId, {DateTime? today}) async {
  final (:finished, :deck) = await store.load();
  final now = today ?? DateTime.now();
  final tomorrow = DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
  for (final item in reviewItems([topicId])) {
    if (!deck.containsKey(item.id)) await store.save(item.id, ReviewEntry(0, tomorrow));
  }
}

class FirestoreReviewStore implements ReviewStore {
  DocumentReference<Map<String, dynamic>>? _doc() {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      return uid == null ? null : FirebaseFirestore.instance.collection('users').doc(uid);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<({List<String> finished, Map<String, ReviewEntry> deck})> load() async {
    final doc = _doc();
    if (doc == null) return (finished: const <String>[], deck: const <String, ReviewEntry>{});
    try {
      final data = (await doc.get()).data() ?? const {};
      return (finished: List<String>.from(data['completedLessons'] ?? const []), deck: parseDeck(data['reviewDeck']));
    } catch (e) {
      debugPrint('Review deck unavailable: $e');
      return (finished: const <String>[], deck: const <String, ReviewEntry>{});
    }
  }

  @override
  Future<void> save(String id, ReviewEntry entry) async {
    final doc = _doc();
    if (doc == null) return;
    try {
      await doc.update({
        FieldPath(['reviewDeck', id]): entry.toMap(),
      });
    } catch (e) {
      debugPrint('Review not saved: $e');
    }
  }
}

/// Lets tests swap the store, like CodeRunnerScope.
class ReviewStoreScope extends InheritedWidget {
  final ReviewStore store;
  const ReviewStoreScope({super.key, required this.store, required super.child});

  static ReviewStore of(BuildContext context) => context.getInheritedWidgetOfExactType<ReviewStoreScope>()?.store ?? FirestoreReviewStore();

  @override
  bool updateShouldNotify(ReviewStoreScope oldWidget) => false;
}
