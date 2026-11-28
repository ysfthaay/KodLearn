import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../widgets/lesson_player.dart';
import 'api.dart';

/// Where the learner is in a lesson, and whether they finished it before.
class LessonProgress {
  final int card;
  final bool finished;
  const LessonProgress({this.card = 0, this.finished = false});
}

DocumentReference<Map<String, dynamic>>? _userDoc() {
  try {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    return uid == null ? null : FirebaseFirestore.instance.collection('users').doc(uid);
  } catch (_) {
    return null; // no Firebase (tests) or signed out
  }
}

/// Reads `lessonProgress.<topicId>` (the last card seen, written by the app)
/// and `completedLessons` (written only by the server).
Future<LessonProgress> loadLessonProgress(String topicId) async {
  final doc = _userDoc();
  if (doc == null) return const LessonProgress();
  try {
    final data = (await doc.get()).data() ?? const {};
    final progress = data['lessonProgress'];
    final card = progress is Map && progress[topicId] is num ? (progress[topicId] as num).toInt() : 0;
    final done = (data['completedLessons'] as List?)?.contains(topicId) ?? false;
    return LessonProgress(card: card, finished: done);
  } catch (e) {
    debugPrint('Lesson progress unavailable: $e');
    return const LessonProgress();
  }
}

/// Remembers the card the learner is on (the Firestore rules allow only
/// this map on the user doc, with a size limit).
Future<void> saveLessonCard(String topicId, int card) async {
  final doc = _userDoc();
  if (doc == null) return;
  try {
    await doc.update({'lessonProgress.$topicId': card});
  } catch (e) {
    debugPrint('Lesson progress not saved: $e');
  }
}

/// Asks the server to mark the lesson finished; it awards the points once.
Future<LessonCompletion?> completeLesson(String topicId) async {
  try {
    final response = await http.post(
      apiUri('/lesson/complete'),
      headers: await authHeaders(),
      body: jsonEncode({'topicId': topicId}),
    );
    if (response.statusCode != 200) return null;
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return LessonCompletion(
      newlyCompleted: data['newlyCompleted'] == true,
      points: (data['points'] as num?)?.toInt() ?? 0,
    );
  } catch (e) {
    debugPrint('Lesson completion failed: $e');
    return null;
  }
}
