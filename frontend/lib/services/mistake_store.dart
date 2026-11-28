import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../data/error_help.dart';
import '../logic/mistakes.dart';
import '../state/preferences.dart';

/// Where the mistakes notebook lives: the learner's own user doc
/// (`mistakes`), readable and writable only by them (firestore.rules).
abstract class MistakeStore {
  Future<Map<String, MistakeEntry>> load();

  /// Writes the given entries; a null value removes that entry.
  Future<void> save(Map<String, MistakeEntry?> changes);

  /// Empties the notebook.
  Future<void> clear();
}

class FirestoreMistakeStore implements MistakeStore {
  DocumentReference<Map<String, dynamic>>? _doc() {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      return uid == null ? null : FirebaseFirestore.instance.collection('users').doc(uid);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Map<String, MistakeEntry>> load() async {
    final doc = _doc();
    if (doc == null) return {};
    try {
      return parseMistakes((await doc.get()).data()?['mistakes']);
    } catch (e) {
      debugPrint('Mistakes notebook unavailable: $e');
      return {};
    }
  }

  @override
  Future<void> save(Map<String, MistakeEntry?> changes) async {
    final doc = _doc();
    if (doc == null || changes.isEmpty) return;
    try {
      await doc.update({
        for (final MapEntry(:key, :value) in changes.entries)
          FieldPath(['mistakes', key]): value == null ? FieldValue.delete() : value.toMap(),
      });
    } catch (e) {
      debugPrint('Mistake not saved: $e');
    }
  }

  @override
  Future<void> clear() async {
    final doc = _doc();
    if (doc == null) return;
    try {
      await doc.update({'mistakes': FieldValue.delete()});
    } catch (e) {
      debugPrint('Notebook not cleared: $e');
    }
  }
}

/// Notes mistakes as they happen, if the learner keeps the notebook on.
/// Recording never blocks or interrupts the lesson.
class MistakeRecorder {
  final MistakeStore store;
  MistakeRecorder(this.store);

  Future<void> _last = Future.value();

  /// One write at a time, so two quick mistakes don't overwrite each other.
  Future<void> _queue(Future<void> Function() job) => _last = _last.then((_) => job()).catchError((Object e) {
        debugPrint('Mistake not recorded: $e');
      });

  Future<void> _record(String id, MistakeType type, {String? name, String? header, DateTime? today}) => _queue(() async {
        final notebook = await store.load();
        final entry = recordedEntry(notebook[id], type, today ?? DateTime.now(), name: name, header: header);
        final drop = notebook.containsKey(id) ? const <String>[] : oldestBeyond(notebook);
        await store.save({for (final d in drop) d: null, id: entry});
      });

  /// A wrong first answer, or a challenge that keeps not passing.
  Future<void> card(String topicId, int card, int block, MistakeType type, {DateTime? today}) =>
      _record(cardMistakeId(topicId, card, block), type, today: today);

  /// The kinds in one run's compiler help, each once.
  Future<void> errors(List<ErrorHelp> help, {DateTime? today}) async {
    for (final h in distinctKinds(help)) {
      await _record(errorMistakeId(h.kind), MistakeType.error, name: h.values['name'], header: h.values['header'], today: today);
    }
  }

  /// "Bunu anladım": removes one entry.
  Future<void> remove(String id) => _queue(() => store.save({id: null}));

  Future<void> clear() => _queue(store.clear);
}

/// Lets tests swap the store, like ReviewStoreScope.
class MistakeStoreScope extends InheritedWidget {
  final MistakeRecorder recorder;
  MistakeStoreScope({super.key, required MistakeStore store, required super.child}) : recorder = MistakeRecorder(store);

  static final MistakeRecorder _default = MistakeRecorder(FirestoreMistakeStore());

  /// The recorder, or null when the learner turned the notebook off.
  static MistakeRecorder? recorderOf(BuildContext context) {
    return PreferencesScope.of(context).mistakeNotebook ? storeOf(context) : null;
  }

  /// The recorder regardless of the setting (the notebook page itself).
  static MistakeRecorder storeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<MistakeStoreScope>()?.recorder ?? _default;

  @override
  bool updateShouldNotify(MistakeStoreScope oldWidget) => false;
}
