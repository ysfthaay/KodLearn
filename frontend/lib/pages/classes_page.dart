import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../data/course_content.dart';
import '../data/lessons.dart';
import '../data/problems.dart';
import '../l10n/app_localizations.dart';
import '../l10n/languages.dart';
import '../services/classes.dart';
import '../theme/kod_palette.dart';
import '../widgets/kodlearn_page.dart';
import '../widgets/notify.dart';

/// Classroom mode (docs/next-steps-plan.md, Phase 7). Learners join a class
/// with its code and see their assignments; teachers (accounts marked on the
/// server) create classes. No grades, no rankings.
class ClassesPage extends StatefulWidget {
  const ClassesPage({super.key});

  @override
  State<ClassesPage> createState() => _ClassesPageState();
}

String classProblemText(AppLocalizations l, String code) => switch (code) {
  'badCode' => l.classErrBadCode,
  'notTeacher' => l.classErrNotTeacher,
  'ownClass' => l.classErrOwn,
  'classFull' => l.classErrFull,
  'tooManyJoined' => l.classErrTooManyJoined,
  'tooManyClasses' => l.classErrTooManyClasses,
  'badName' => l.classErrBadName,
  'tooMany' => l.classErrTooMany,
  _ => l.classErrGeneric,
};

String _topicTitle(String id) {
  for (final ch in kCourseContent) {
    for (final t in ch.topics) {
      if (t.id == id) return t.title;
    }
  }
  return id;
}

String assignmentTitle(Assignment a) => a.isLesson ? _topicTitle(a.id) : (findProblemById(a.id)?.title ?? a.id);

class _ClassesPageState extends State<ClassesPage> {
  MyClasses? _mine;
  String? _loadError;
  final _code = TextEditingController();
  final _name = TextEditingController();
  String? _joinError, _createError;
  var _busy = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_mine == null && _loadError == null) _load();
  }

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    super.dispose();
  }

  ClassesApi get _api => ClassesScope.of(context);

  Future<void> _load() async {
    try {
      final mine = await _api.mine();
      if (mounted)
        setState(() {
          _mine = mine;
          _loadError = null;
        });
    } catch (e) {
      if (mounted) setState(() => _loadError = e is ClassProblem ? e.code : 'serverError');
    }
  }

  Future<void> _join() async {
    final l = context.l10n;
    if (_code.text.trim().isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _joinError = null;
    });
    try {
      final c = await _api.join(_code.text);
      _code.clear();
      if (mounted) showMessage(context, l.classesJoinedNow(c.name));
      await _load();
    } on ClassProblem catch (e) {
      if (mounted) setState(() => _joinError = classProblemText(l, e.code));
    } catch (_) {
      if (mounted) setState(() => _joinError = l.classErrGeneric);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _create() async {
    final l = context.l10n;
    if (_name.text.trim().isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _createError = null;
    });
    try {
      final c = await _api.create(_name.text);
      _name.clear();
      if (mounted) context.go('/classes/${c.id}');
    } on ClassProblem catch (e) {
      if (mounted) setState(() => _createError = classProblemText(l, e.code));
    } catch (_) {
      if (mounted) setState(() => _createError = l.classErrGeneric);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _leave(JoinedClass c) async {
    final l = context.l10n;
    final yes = await confirmClassAction(context, l.classesLeaveConfirm(c.name), l.classesLeaveYes);
    if (!yes || !mounted) return;
    try {
      await _api.leave(c.id);
    } catch (_) {
      if (mounted) showMessage(context, l.classErrGeneric);
    }
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final mine = _mine;
    return KodPageLayout(
      banner: PageBanner(
        leading: const BannerIconTile(icon: Icons.groups_rounded),
        title: l.classesTitle,
        subtitle: l.classesSubtitle,
      ),
      panel: (scrollable) => ContentPanel(
        title: l.classesTitle,
        subtitle: l.classesSubtitle,
        scrollable: scrollable,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            classHeading(l.classesJoinTitle),
            _inputRow(controller: _code, hint: l.classesJoinHint, button: l.classesJoin, onGo: _join, error: _joinError, capitals: true),
            if (_loadError != null)
              classNote(Icons.cloud_off_rounded, l.classErrGeneric)
            else if (mine == null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: CircularProgressIndicator(color: kod.accent),
                ),
              )
            else ...[
              if (mine.joined.isEmpty)
                classNote(Icons.school_outlined, l.classesNone)
              else ...[
                for (final c in mine.joined) _joined(context, c),
                classNote(Icons.visibility_outlined, l.classesWhatTeacherSees),
              ],
              if (mine.isTeacher) ...[
                classHeading(l.classesTeaching),
                _inputRow(controller: _name, hint: l.classesCreateHint, button: l.classesCreate, onGo: _create, error: _createError),
                for (final c in mine.teaching) _taught(context, c),
              ],
            ],
          ],
        ),
      ),
      right: const [],
    );
  }

  Widget _inputRow({
    required TextEditingController controller,
    required String hint,
    required String button,
    required VoidCallback onGo,
    String? error,
    bool capitals = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: TextField(
              controller: controller,
              textCapitalization: capitals ? TextCapitalization.characters : TextCapitalization.sentences,
              onSubmitted: (_) => onGo(),
              decoration: InputDecoration(labelText: hint, errorText: error, errorMaxLines: 3, isDense: true),
            ),
          ),
          FilledButton(onPressed: _busy ? null : onGo, child: Text(button)),
        ],
      ),
    );
  }

  Widget _joined(BuildContext context, JoinedClass c) {
    final l = context.l10n;
    return classCard(
      children: [
        Text(
          c.name,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: kod.ink),
        ),
        if (c.teacher != null) Text(l.classesTeacher(c.teacher!), style: TextStyle(fontSize: 13, color: kod.inkMuted)),
        const SizedBox(height: 8),
        Text(
          l.classesAssignments,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: kod.ink),
        ),
        if (c.assignments.isEmpty)
          Text(l.classesNoAssignments, style: TextStyle(fontSize: 13.5, color: kod.inkMuted))
        else
          for (final a in c.assignments)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                a.done ? Icons.check_circle_rounded : (a.isLesson ? Icons.school_outlined : Icons.code_rounded),
                color: a.done ? kod.success : kod.inkMuted,
              ),
              title: Text(assignmentTitle(a), style: TextStyle(fontSize: 14, color: kod.ink)),
              subtitle: a.done ? Text(l.classesDone, style: TextStyle(fontSize: 12, color: kod.inkMuted)) : null,
              trailing: Icon(Icons.chevron_right_rounded, color: kod.inkMuted),
              onTap: () => context.go(a.isLesson ? '/context/${a.id}' : '/editor?id=${a.id}'),
            ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => _leave(c),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: Text(l.classesLeave),
            style: TextButton.styleFrom(foregroundColor: kod.inkMuted),
          ),
        ),
      ],
    );
  }

  Widget _taught(BuildContext context, TaughtClass c) {
    final l = context.l10n;
    return Card(
      color: kod.surface,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(Icons.groups_rounded, color: kod.accent),
        title: Text(
          c.name,
          style: TextStyle(fontWeight: FontWeight.w700, color: kod.ink),
        ),
        subtitle: Text('${l.classesCode(c.code)} · ${l.classesCounts(c.members, c.assignments)}', style: TextStyle(color: kod.inkMuted)),
        trailing: Icon(Icons.chevron_right_rounded, color: kod.inkMuted),
        onTap: () => context.go('/classes/${c.id}'),
      ),
    );
  }
}

Future<bool> confirmClassAction(BuildContext context, String text, String yes) async {
  final l = context.l10n;
  final r = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(text),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(yes)),
      ],
    ),
  );
  return r == true;
}

Widget classHeading(String text) => Padding(
  padding: const EdgeInsets.only(top: 14, bottom: 6),
  child: Semantics(
    header: true,
    child: Text(
      text,
      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: kod.ink),
    ),
  ),
);

Widget classNote(IconData icon, String text) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, size: 22, color: kod.inkMuted),
      const SizedBox(width: 10),
      Expanded(
        child: Text(text, style: TextStyle(fontSize: 14, color: kod.ink, height: 1.5)),
      ),
    ],
  ),
);

Widget classCard({required List<Widget> children}) => Container(
  margin: const EdgeInsets.only(bottom: 10),
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(
    color: kod.surface,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: kod.ink.withValues(alpha: 0.1)),
  ),
  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
);

/// A teacher's class: the code to share, the assignments, and how the class
/// is doing (who finished, how far each lesson got, problems worked on).
class ClassPage extends StatefulWidget {
  final String classId;
  const ClassPage({super.key, required this.classId});

  @override
  State<ClassPage> createState() => _ClassPageState();
}

class _ClassPageState extends State<ClassPage> {
  ClassReport? _report;
  String? _error;

  ClassesApi get _api => ClassesScope.of(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_report == null && _error == null) _load();
  }

  Future<void> _load() async {
    try {
      final r = await _api.report(widget.classId);
      if (mounted)
        setState(() {
          _report = r;
          _error = null;
        });
    } catch (e) {
      if (mounted) setState(() => _error = e is ClassProblem ? e.code : 'serverError');
    }
  }

  Future<void> _editAssignments(ClassReport r) async {
    final l = context.l10n;
    final picked = await showDialog<List<Assignment>>(
      context: context,
      builder: (_) => _AssignmentPicker(initial: r.assignments),
    );
    if (picked == null || !mounted) return;
    try {
      await _api.setAssignments(r.id, picked);
      if (mounted) showMessage(context, l.classSaved);
    } on ClassProblem catch (e) {
      if (mounted) showMessage(context, classProblemText(l, e.code));
    }
    await _load();
  }

  Future<void> _remove(ClassReport r, ClassMember m) async {
    final l = context.l10n;
    if (!await confirmClassAction(context, l.classRemoveConfirm(m.name ?? l.classUnnamed), l.classRemoveYes) || !mounted) return;
    try {
      await _api.removeMember(r.id, m.uid);
    } catch (_) {
      if (mounted) showMessage(context, l.classErrGeneric);
    }
    await _load();
  }

  Future<void> _delete(ClassReport r) async {
    final l = context.l10n;
    if (!await confirmClassAction(context, l.classDeleteConfirm, l.classDeleteYes) || !mounted) return;
    try {
      await _api.delete(r.id);
      if (mounted) context.go('/classes');
    } catch (_) {
      if (mounted) showMessage(context, l.classErrGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final r = _report;
    final title = r?.name ?? l.classesTitle;
    return KodPageLayout(
      banner: PageBanner(
        leading: const BannerIconTile(icon: Icons.groups_rounded),
        title: title,
        subtitle: r == null ? null : l.classShareCode(r.code),
        actions: [BannerButton(icon: Icons.arrow_back_rounded, label: l.classesTitle, onPressed: () => context.go('/classes'))],
      ),
      panel: (scrollable) => ContentPanel(
        title: title,
        subtitle: r == null ? '' : l.classesCounts(r.members.length, r.assignments.length),
        scrollable: scrollable,
        child: _error != null
            ? classNote(Icons.info_outline_rounded, classProblemText(l, _error!))
            : r == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: CircularProgressIndicator(color: kod.accent),
                ),
              )
            : _body(context, r),
      ),
      right: const [],
    );
  }

  Widget _body(BuildContext context, ClassReport r) {
    final l = context.l10n;
    final total = r.members.length;
    List<String> finishers(int i) => [
      for (final m in r.members)
        if (i < m.done.length && m.done[i]) m.name ?? l.classUnnamed,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SelectableText(
              l.classesCode(r.code),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: 1.5, color: kod.ink),
            ),
            OutlinedButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: r.code));
                if (context.mounted) showMessage(context, l.classCopied);
              },
              icon: const Icon(Icons.copy_rounded, size: 16),
              label: Text(l.classCopy),
            ),
            FilledButton.icon(
              onPressed: () => _editAssignments(r),
              icon: const Icon(Icons.edit_note_rounded, size: 18),
              label: Text(l.classEditAssignments),
            ),
          ],
        ),
        classHeading(l.classesAssignments),
        if (r.assignments.isEmpty) classNote(Icons.assignment_outlined, l.classNothingAssigned),
        for (final (i, a) in r.assignments.indexed)
          classCard(
            children: [
              Row(
                children: [
                  Icon(a.isLesson ? Icons.school_outlined : Icons.code_rounded, size: 18, color: kod.accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      assignmentTitle(a),
                      style: TextStyle(fontWeight: FontWeight.w700, color: kod.ink),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              if (a.isLesson) ...[
                for (final lr in r.lessons.where((x) => x.topicId == a.id)) ...[
                  Text(l.classFinished(lr.done, total), style: TextStyle(fontSize: 13, color: kod.ink)),
                  const SizedBox(height: 6),
                  Text(l.classHowFar, style: TextStyle(fontSize: 12, color: kod.inkMuted)),
                  const SizedBox(height: 4),
                  _CardBars(report: lr, total: total),
                ],
              ] else
                for (final pr in r.problems.where((x) => x.id == a.id))
                  Text(l.classProblemStats(pr.done, pr.started, total), style: TextStyle(fontSize: 13, color: kod.ink)),
              if (finishers(i).isNotEmpty) ...[
                const SizedBox(height: 6),
                Text('${l.classesDone}: ${finishers(i).join(', ')}', style: TextStyle(fontSize: 12.5, color: kod.inkMuted)),
              ],
            ],
          ),
        classHeading(l.classStudents),
        if (r.members.isEmpty) classNote(Icons.person_add_alt_rounded, l.classNoStudents),
        for (final m in r.members)
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.person_outline_rounded, color: kod.inkMuted),
            title: Text(m.name ?? l.classUnnamed, style: TextStyle(color: kod.ink)),
            subtitle: r.assignments.isEmpty
                ? null
                : Text(l.classFinished(m.done.where((d) => d).length, r.assignments.length), style: TextStyle(color: kod.inkMuted)),
            trailing: IconButton(
              tooltip: l.classRemove,
              icon: Icon(Icons.person_remove_outlined, color: kod.inkMuted),
              onPressed: () => _remove(r, m),
            ),
          ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => _delete(r),
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            label: Text(l.classDelete),
            style: TextButton.styleFrom(foregroundColor: kod.inkMuted),
          ),
        ),
      ],
    );
  }
}

/// One small bar per card: how many learners reached it.
class _CardBars extends StatelessWidget {
  final LessonReport report;
  final int total;
  const _CardBars({required this.report, required this.total});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        for (final (i, n) in report.reached.indexed)
          Tooltip(
            message: l.classCardReached(i + 1, n, total),
            child: Semantics(
              label: l.classCardReached(i + 1, n, total),
              child: Container(
                width: 22,
                height: 28,
                alignment: Alignment.bottomCenter,
                decoration: BoxDecoration(color: kod.ink.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(4)),
                child: FractionallySizedBox(
                  heightFactor: total == 0 ? 0 : n / total,
                  widthFactor: 1,
                  child: Container(
                    decoration: BoxDecoration(color: kod.accent.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(4)),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Picks lessons (by chapter) and problems for a class.
class _AssignmentPicker extends StatefulWidget {
  final List<Assignment> initial;
  const _AssignmentPicker({required this.initial});

  @override
  State<_AssignmentPicker> createState() => _AssignmentPickerState();
}

class _AssignmentPickerState extends State<_AssignmentPicker> {
  late final List<Assignment> _picked = [...widget.initial];

  void _toggle(Assignment a, bool on) => setState(() => on ? _picked.add(a) : _picked.remove(a));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lessons = [
      for (final ch in kCourseContent)
        for (final t in ch.topics)
          if (lessonFor(t.id) != null) (ch.title, Assignment('lesson', t.id)),
    ];
    final problems = [for (final p in kProblems) Assignment('problem', p.id)];
    Widget tile(Assignment a) => CheckboxListTile(
      dense: true,
      value: _picked.contains(a),
      onChanged: (v) => _toggle(a, v ?? false),
      title: Text(assignmentTitle(a)),
      controlAffinity: ListTileControlAffinity.leading,
    );
    return AlertDialog(
      title: Text(l.classEditAssignments),
      content: SizedBox(
        width: 520,
        height: 520,
        child: ListView(
          children: [
            classHeading(l.classLessons),
            for (final (i, (chapter, a)) in lessons.indexed) ...[
              if (i == 0 || lessons[i - 1].$1 != chapter)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    chapter,
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: kod.inkMuted),
                  ),
                ),
              tile(a),
            ],
            classHeading(l.classProblems),
            for (final a in problems) tile(a),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, _picked), child: Text(l.classSave)),
      ],
    );
  }
}
