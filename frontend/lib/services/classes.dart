// Classroom mode (docs/next-steps-plan.md, Phase 7): the app's side of
// /api/code/classes. Everything goes through the server; Firestore doesn't
// open classes to clients, so a learner never sees classmates' names.

import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

import 'api.dart';

/// A lesson (topic id) or a problem (problem id) the teacher assigned.
class Assignment {
  final String kind; // lesson | problem
  final String id;

  /// For a learner: whether they have finished it.
  final bool done;
  const Assignment(this.kind, this.id, {this.done = false});

  bool get isLesson => kind == 'lesson';
  String get key => '$kind:$id';

  factory Assignment.fromJson(Map j) => Assignment('${j['kind']}', '${j['id']}', done: j['done'] == true);
  Map<String, String> toJson() => {'kind': kind, 'id': id};

  @override
  bool operator ==(Object other) => other is Assignment && other.key == key;
  @override
  int get hashCode => key.hashCode;
}

class JoinedClass {
  final String id, name;
  final String? teacher;
  final List<Assignment> assignments;
  const JoinedClass({required this.id, required this.name, this.teacher, this.assignments = const []});

  factory JoinedClass.fromJson(Map j) => JoinedClass(
        id: '${j['id']}',
        name: '${j['name']}',
        teacher: j['teacher'] as String?,
        assignments: [for (final a in (j['assignments'] as List? ?? const [])) Assignment.fromJson(a as Map)],
      );
}

class TaughtClass {
  final String id, name, code;
  final int members, assignments;
  const TaughtClass({required this.id, required this.name, required this.code, this.members = 0, this.assignments = 0});

  factory TaughtClass.fromJson(Map j) => TaughtClass(
        id: '${j['id']}',
        name: '${j['name']}',
        code: '${j['code']}',
        members: (j['members'] as num?)?.toInt() ?? 0,
        assignments: (j['assignments'] as num?)?.toInt() ?? 0,
      );
}

class MyClasses {
  final bool isTeacher;
  final List<TaughtClass> teaching;
  final List<JoinedClass> joined;
  const MyClasses({this.isTeacher = false, this.teaching = const [], this.joined = const []});

  factory MyClasses.fromJson(Map j) => MyClasses(
        isTeacher: j['isTeacher'] == true,
        teaching: [for (final c in (j['teaching'] as List? ?? const [])) TaughtClass.fromJson(c as Map)],
        joined: [for (final c in (j['joined'] as List? ?? const [])) JoinedClass.fromJson(c as Map)],
      );
}

class ClassMember {
  final String uid;
  final String? name;

  /// Per assignment, in the class's order.
  final List<bool> done;
  const ClassMember(this.uid, this.name, this.done);
}

class LessonReport {
  final String topicId;
  final int cards, done;

  /// How many learners reached each card.
  final List<int> reached;
  const LessonReport(this.topicId, this.cards, this.reached, this.done);
}

class ProblemReport {
  final String id;
  final int done, started;
  const ProblemReport(this.id, this.done, this.started);
}

class ClassReport {
  final String id, name, code;
  final List<Assignment> assignments;
  final List<ClassMember> members;
  final List<LessonReport> lessons;
  final List<ProblemReport> problems;
  const ClassReport({
    required this.id,
    required this.name,
    required this.code,
    this.assignments = const [],
    this.members = const [],
    this.lessons = const [],
    this.problems = const [],
  });

  factory ClassReport.fromJson(Map j) => ClassReport(
        id: '${j['id']}',
        name: '${j['name']}',
        code: '${j['code']}',
        assignments: [for (final a in (j['assignments'] as List? ?? const [])) Assignment.fromJson(a as Map)],
        members: [
          for (final m in (j['members'] as List? ?? const []).cast<Map>())
            ClassMember('${m['uid']}', m['name'] as String?, [for (final d in (m['done'] as List? ?? const [])) d == true]),
        ],
        lessons: [
          for (final l in (j['lessons'] as List? ?? const []).cast<Map>())
            LessonReport('${l['id']}', (l['cards'] as num).toInt(), [for (final n in l['reached'] as List) (n as num).toInt()], (l['done'] as num).toInt()),
        ],
        problems: [
          for (final p in (j['problems'] as List? ?? const []).cast<Map>())
            ProblemReport('${p['id']}', (p['done'] as num).toInt(), (p['started'] as num).toInt()),
        ],
      );
}

/// A refusal from the server: `badCode`, `notTeacher`, `classFull`…
class ClassProblem implements Exception {
  final String code;
  const ClassProblem(this.code);
  @override
  String toString() => 'ClassProblem($code)';
}

abstract class ClassesApi {
  Future<MyClasses> mine();
  Future<TaughtClass> create(String name);
  Future<JoinedClass> join(String code);
  Future<void> leave(String classId);
  Future<ClassReport> report(String classId);
  Future<List<Assignment>> setAssignments(String classId, List<Assignment> assignments);
  Future<void> rename(String classId, String name);
  Future<void> removeMember(String classId, String uid);
  Future<void> delete(String classId);
}

class HttpClassesApi implements ClassesApi {
  Future<Object?> _call(String method, String path, [Object? body]) async {
    final uri = apiUri('/classes$path');
    final headers = await authHeaders();
    final encoded = body == null ? null : jsonEncode(body);
    final r = switch (method) {
      'GET' => await http.get(uri, headers: headers),
      'POST' => await http.post(uri, headers: headers, body: encoded),
      'PUT' => await http.put(uri, headers: headers, body: encoded),
      _ => await http.delete(uri, headers: headers),
    };
    final data = r.body.isEmpty ? null : jsonDecode(r.body);
    if (r.statusCode >= 400) throw ClassProblem(data is Map ? '${data['code'] ?? 'serverError'}' : 'serverError');
    return data;
  }

  @override
  Future<MyClasses> mine() async => MyClasses.fromJson(await _call('GET', '') as Map);

  @override
  Future<TaughtClass> create(String name) async => TaughtClass.fromJson(await _call('POST', '', {'name': name}) as Map);

  @override
  Future<JoinedClass> join(String code) async => JoinedClass.fromJson(await _call('POST', '/join', {'code': code}) as Map);

  @override
  Future<void> leave(String classId) => _call('POST', '/${Uri.encodeComponent(classId)}/leave');

  @override
  Future<ClassReport> report(String classId) async => ClassReport.fromJson(await _call('GET', '/${Uri.encodeComponent(classId)}') as Map);

  @override
  Future<List<Assignment>> setAssignments(String classId, List<Assignment> assignments) async {
    final r = await _call('PUT', '/${Uri.encodeComponent(classId)}/assignments', {'assignments': [for (final a in assignments) a.toJson()]}) as Map;
    return [for (final a in r['assignments'] as List) Assignment.fromJson(a as Map)];
  }

  @override
  Future<void> rename(String classId, String name) => _call('PUT', '/${Uri.encodeComponent(classId)}/name', {'name': name});

  @override
  Future<void> removeMember(String classId, String uid) =>
      _call('DELETE', '/${Uri.encodeComponent(classId)}/members/${Uri.encodeComponent(uid)}');

  @override
  Future<void> delete(String classId) => _call('DELETE', '/${Uri.encodeComponent(classId)}');
}

/// Lets tests swap the API, like CodeRunnerScope.
class ClassesScope extends InheritedWidget {
  final ClassesApi api;
  const ClassesScope({super.key, required this.api, required super.child});

  static final ClassesApi _default = HttpClassesApi();

  static ClassesApi of(BuildContext context) => context.getInheritedWidgetOfExactType<ClassesScope>()?.api ?? _default;

  @override
  bool updateShouldNotify(ClassesScope oldWidget) => false;
}
