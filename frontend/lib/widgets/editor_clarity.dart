import 'package:flutter/material.dart';

import '../logic/output_diff.dart';
import '../state/preferences.dart';
import 'read_aloud.dart';
import '../theme/kod_palette.dart';
import '../l10n/languages.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Phase 3 (clarity) pieces of the editor, docs/accessibility-plan.md:
//
//   TaskCard        the full task and the exact expected output, up front
//   RunStatusBar    one always-present line saying what just happened —
//                   it never appears or disappears, so nothing shifts
//   ComparisonView  expected vs actual output, line by line, in the
//                   terminal area's "Karşılaştırma" tab
//   PanelTab        the TERMINAL / KARŞILAŞTIRMA tab buttons
// ─────────────────────────────────────────────────────────────────────────────

Color get _kAccent => kod.accent;
Color get _kText => kod.ink;
Color get _kSubtitle => kod.inkMuted;
Color get _kSuccess => kod.success;
// Warm amber for normal setbacks (compile errors, wrong output, a failed
// check): noticeable, but not an alarm (accessibility Phase 6).
Color get _kGentle => kod.gentle;

enum RunPhase { idle, running, grading, graded, gradeFailed }

/// What the backend said about the last graded run (POST /run).
class RunOutcome {
  /// SUCCESS | COMPILE_ERROR | RUNTIME_ERROR
  final String status;
  final int accuracy;

  /// exact | whitespace | case | contains | similarity (null if ungraded)
  final String? gradeCheck;
  final String? expectedOutput;
  final String? output;
  final bool newlyCompleted;

  const RunOutcome({
    required this.status,
    required this.accuracy,
    this.gradeCheck,
    this.expectedOutput,
    this.output,
    this.newlyCompleted = false,
  });

  factory RunOutcome.fromResponse(Map<String, dynamic> data) {
    final result = (data['result'] as Map?) ?? const {};
    return RunOutcome(
      status: (result['status'] as String?) ?? 'SUCCESS',
      accuracy: (data['accuracy'] as num?)?.toInt() ?? 0,
      gradeCheck: data['gradeCheck'] as String?,
      expectedOutput: data['expectedOutput'] as String?,
      output: result['output'] as String?,
      newlyCompleted: data['newlyCompleted'] == true,
    );
  }

  bool get passed => accuracy >= 90;

  /// Line-by-line comparison, when the program ran and there is an
  /// expected output to compare with.
  OutputDiff? get diff =>
      status == 'SUCCESS' && expectedOutput != null ? OutputDiff.compare(expectedOutput!, output ?? '') : null;
}

// ─────────────────────────────────────────────────────────────────────────────
// Task card
// ─────────────────────────────────────────────────────────────────────────────

class TaskCard extends StatelessWidget {
  final String? description;
  final String? expectedOutput;
  final String fallbackSummary;
  final bool loading;
  final bool expanded;
  final VoidCallback onToggle;

  /// Step-by-step checklist ("Adım adım problemler"); null when off.
  final List<String>? steps;
  final Set<int> stepsDone;
  final void Function(int index)? onToggleStep;

  /// Tallest the open card's body may get; longer content scrolls inside
  /// the card so it never squeezes the code editor below.
  final double maxBodyHeight;

  /// Side-panel variant (wide editor): fills the column's height and
  /// scrolls inside; when hidden it becomes a slim vertical tab.
  final bool side;

  /// "Need a refresher?": the lesson card this problem relies on (lessons
  /// plan, Phase 5). Null when there's none in this language.
  final String? refresherTitle;
  final VoidCallback? onRefresher;

  const TaskCard({
    super.key,
    required this.description,
    required this.expectedOutput,
    required this.fallbackSummary,
    required this.loading,
    required this.expanded,
    required this.onToggle,
    this.steps,
    this.stepsDone = const {},
    this.onToggleStep,
    this.maxBodyHeight = 240,
    this.side = false,
    this.refresherTitle,
    this.onRefresher,
  });

  Widget _fill(Widget body) => side ? Expanded(child: body) : body;

  @override
  Widget build(BuildContext context) {
    final text = description ?? (loading ? context.l10n.taskLoading : fallbackSummary);
    if (side && !expanded) {
      return _SideTab(
        progress: steps == null ? null : '${stepsDone.length}/${steps!.length}',
        onTap: onToggle,
      );
    }
    return Container(
      decoration: BoxDecoration(
        color: kod.surface.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kAccent.withValues(alpha: 0.18), width: 1.5),
      ),
      child: Column(
        // On top of the editor: size to the content. As a side panel: fill
        // the column, with the body scrolling inside.
        mainAxisSize: side ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header doubles as the show/hide toggle.
          Semantics(
            button: true,
            expanded: expanded,
            label: expanded ? context.l10n.taskHide : context.l10n.taskShow,
            excludeSemantics: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onToggle,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: _kAccent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.assignment_rounded, size: 16, color: _kAccent),
                    ),
                    const SizedBox(width: 10),
                    Text(context.l10n.task, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _kText)),
                    if (steps != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: _kAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text('${stepsDone.length}/${steps!.length}',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _kAccent)),
                      ),
                    ],
                    const SizedBox(width: 10),
                    if (!expanded)
                      Expanded(
                        child: Text(
                          text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: _kSubtitle),
                        ),
                      )
                    else
                      const Spacer(),
                    Text(expanded ? context.l10n.hide : context.l10n.show,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _kAccent)),
                    Icon(expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: _kAccent, size: 20),
                  ],
                ),
              ),
            ),
          ),
          if (expanded)
            _fill(Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: LayoutBuilder(builder: (context, c) {
                final task = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            text,
                            style: TextStyle(
                                fontSize: 13, color: _kText, height: PreferencesScope.readingHeight(context, 1.5)),
                          ),
                        ),
                        // "Sesli okuma": the task and the expected output.
                        ReadAloudButton(
                          id: 'task',
                          text: expectedOutput == null
                              ? text
                              : context.l10n.taskReadAloud(text, expectedOutput!.trim().split('\n').join(', ')),
                        ),
                      ],
                    ),
                    if (refresherTitle != null && onRefresher != null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Tooltip(
                          message: context.l10n.lessonRefresherHint,
                          child: TextButton.icon(
                            onPressed: onRefresher,
                            icon: const Icon(Icons.school_rounded, size: 16),
                            label: Text(context.l10n.lessonRefresher(refresherTitle!)),
                            style: TextButton.styleFrom(
                              foregroundColor: _kAccent,
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                            ),
                          ),
                        ),
                      ),
                    if (expectedOutput != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        context.l10n.expectedOutput,
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _kSubtitle, letterSpacing: 0.3),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: SelectableText(
                          expectedOutput!.replaceAll(RegExp(r'\n+$'), ''),
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 13,
                            height: 1.5,
                            color: Color(0xFF98C379),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
                final checklist = steps == null
                    ? null
                    : _StepChecklist(steps: steps!, done: stepsDone, onToggle: onToggleStep);

                // Wide: task | steps side by side, each scrolling on its own.
                // Narrow: one column. Either way the body is capped at
                // [maxBodyHeight].
                final Widget body;
                if (checklist != null && c.maxWidth >= 680 && !side) {
                  body = Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: SingleChildScrollView(child: task)),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: SingleChildScrollView(
                          child: Container(
                            padding: const EdgeInsets.only(left: 16),
                            decoration: BoxDecoration(
                              border: Border(left: BorderSide(color: _kAccent.withValues(alpha: 0.15))),
                            ),
                            child: checklist,
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  body = SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [task, if (checklist != null) ...[const SizedBox(height: 12), checklist]],
                    ),
                  );
                }
                // The side panel has its own height; on top, cap it.
                if (side) return body;
                return ConstrainedBox(constraints: BoxConstraints(maxHeight: maxBodyHeight), child: body);
              }),
            )),
        ],
      ),
    );
  }
}

/// The hidden side panel: a slim vertical tab that brings it back.
class _SideTab extends StatelessWidget {
  final String? progress;
  final VoidCallback onTap;
  const _SideTab({required this.progress, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      expanded: false,
      label: progress == null ? context.l10n.taskShow : context.l10n.taskShowWithSteps(progress!),
      excludeSemantics: true,
      child: Material(
        color: kod.surface.withValues(alpha: 0.85),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: _kAccent.withValues(alpha: 0.18), width: 1.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(
              children: [
                Icon(Icons.chevron_left_rounded, color: _kAccent),
                const SizedBox(height: 8),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: _kAccent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.assignment_rounded, size: 16, color: _kAccent),
                ),
                if (progress != null) ...[
                  const SizedBox(height: 8),
                  Text(progress!, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _kAccent)),
                ],
                const SizedBox(height: 12),
                RotatedBox(
                  quarterTurns: 1,
                  child: Text(context.l10n.task, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _kText)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Adım adım" checklist: tickable steps, a progress bar, and the current
/// (first unticked) step emphasised. Code in `backticks` is monospaced.
class _StepChecklist extends StatelessWidget {
  final List<String> steps;
  final Set<int> done;
  final void Function(int index)? onToggle;

  const _StepChecklist({required this.steps, required this.done, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final count = done.length;
    final allDone = count >= steps.length;
    final current = List.generate(steps.length, (i) => i).where((i) => !done.contains(i)).firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(context.l10n.steps,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _kSubtitle, letterSpacing: 0.3)),
            const Spacer(),
            Text(
              allDone ? context.l10n.stepsAllDone : context.l10n.stepsCount(count, steps.length),
              style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w700, color: allDone ? _kSuccess : _kAccent),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: steps.isEmpty ? 0 : count / steps.length,
            minHeight: 5,
            backgroundColor: _kAccent.withValues(alpha: 0.12),
            valueColor: AlwaysStoppedAnimation<Color>(allDone ? _kSuccess : _kAccent),
            // The value must be numeric, so the count goes in the label.
            semanticsLabel: context.l10n.stepsProgressLabel(count, steps.length),
          ),
        ),
        const SizedBox(height: 4),
        for (var i = 0; i < steps.length; i++)
          CheckboxListTile(
            value: done.contains(i),
            onChanged: onToggle == null ? null : (_) => onToggle!(i),
            controlAffinity: ListTileControlAffinity.leading,
            dense: true,
            contentPadding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            activeColor: _kAccent,
            title: _StepText(
              '${i + 1}. ${steps[i]}',
              done: done.contains(i),
              current: i == current,
            ),
          ),
      ],
    );
  }
}

class _StepText extends StatelessWidget {
  final String text;
  final bool done;
  final bool current;
  const _StepText(this.text, {required this.done, required this.current});

  @override
  Widget build(BuildContext context) {
    final base = TextStyle(
      fontSize: 13,
      height: PreferencesScope.readingHeight(context, 1.45),
      color: done ? _kSubtitle : _kText,
      fontWeight: current ? FontWeight.w700 : FontWeight.w400,
      decoration: done ? TextDecoration.lineThrough : null,
      decorationColor: _kSubtitle,
    );
    final parts = text.split('`');
    return Text.rich(TextSpan(
      style: base,
      children: [
        for (var i = 0; i < parts.length; i++)
          TextSpan(
            text: parts[i],
            style: i.isOdd
                ? TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12.5,
                    backgroundColor: _kAccent.withValues(alpha: 0.08),
                    color: done ? _kSubtitle : (kod.isDark ? kod.accentLight : const Color(0xFF8A3B00)),
                  )
                : null,
          ),
      ],
    ));
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Status bar
// ─────────────────────────────────────────────────────────────────────────────

class RunStatusBar extends StatelessWidget {
  final RunPhase phase;
  final RunOutcome? outcome;
  final bool hasProblem;
  final int errorLine;
  final VoidCallback onShowComparison;
  final VoidCallback onShowTerminal;

  const RunStatusBar({
    super.key,
    required this.phase,
    required this.outcome,
    required this.hasProblem,
    required this.errorLine,
    required this.onShowComparison,
    required this.onShowTerminal,
  });

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color color, String text, String? action, VoidCallback? onAction) = _describe(context);
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    // Fixed height (room for two lines) so the editor below never moves
    // when the message changes.
    final height = 20 + 2 * 13 * 1.4 * textScale;

    return Semantics(
      liveRegion: true, // screen readers announce each new status
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: color == _kSubtitle ? kod.surface.withValues(alpha: 0.55) : color.withValues(alpha: 0.10),
          border: Border(bottom: BorderSide(color: color.withValues(alpha: 0.25))),
        ),
        child: Row(
          children: [
            Icon(icon, color: color == _kSubtitle ? _kAccent : color, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                  color: color == _kSubtitle ? _kText : color,
                ),
              ),
            ),
            if (action != null) ...[
              const SizedBox(width: 10),
              TextButton.icon(
                onPressed: onAction,
                icon: const Icon(Icons.compare_arrows_rounded, size: 16),
                label: Text(action),
                style: TextButton.styleFrom(foregroundColor: _kAccent, visualDensity: VisualDensity.compact),
              ),
            ],
          ],
        ),
      ),
    );
  }

  (IconData, Color, String, String?, VoidCallback?) _describe(BuildContext context) {
    switch (phase) {
      case RunPhase.idle:
        return (
          Icons.info_outline_rounded,
          _kSubtitle,
          hasProblem ? context.l10n.statusIdleWithTask : context.l10n.statusIdle,
          null,
          null,
        );
      case RunPhase.running:
        return (Icons.play_circle_outline_rounded, _kSubtitle, context.l10n.statusRunning, null, null);
      case RunPhase.grading:
        return (Icons.hourglass_top_rounded, _kSubtitle, context.l10n.statusGrading, null, null);
      case RunPhase.gradeFailed:
        return (Icons.cloud_off_rounded, _kGentle, context.l10n.statusGradeFailed, null, null);
      case RunPhase.graded:
        break;
    }

    final o = outcome!;
    if (o.status == 'COMPILE_ERROR') {
      final where = errorLine > 0 ? context.l10n.statusLookAtLine(errorLine) : '';
      return (
        Icons.build_circle_outlined,
        _kGentle,
        context.l10n.statusCompileError(where),
        context.l10n.terminal,
        onShowTerminal,
      );
    }
    if (o.status == 'RUNTIME_ERROR') {
      return (
        Icons.build_circle_outlined,
        _kGentle,
        context.l10n.statusRuntimeError,
        context.l10n.terminal,
        onShowTerminal,
      );
    }
    if (!hasProblem || o.expectedOutput == null) {
      return (Icons.check_circle_outline_rounded, _kSubtitle, context.l10n.statusRan, null, null);
    }
    if (o.passed) {
      final note = switch (o.gradeCheck) {
        'contains' => context.l10n.statusNoteContains,
        'case' => context.l10n.statusNoteCase,
        _ => '',
      };
      final points = o.newlyCompleted ? context.l10n.statusPoints : '';
      switch (PreferencesScope.celebrationOf(context)) {
        case 'full':
          return (Icons.celebration_rounded, _kSuccess, context.l10n.statusSolvedFull(points, note), null, null);
        case 'quiet':
          return (Icons.check_rounded, _kSuccess, context.l10n.statusSolvedQuiet(points, note), null, null);
        default:
          return (Icons.check_rounded, _kSubtitle, context.l10n.statusSolvedOff(points, note), null, null);
      }
    }
    final diff = o.diff!;
    final detail = diff.detail(context.l10n);
    return (
      Icons.compare_arrows_rounded,
      _kAccent,
      detail == null ? diff.summary(context.l10n) : '${diff.summary(context.l10n)} $detail',
      context.l10n.showDifference,
      onShowComparison,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Comparison view (dark, lives in the terminal area)
// ─────────────────────────────────────────────────────────────────────────────

class ComparisonView extends StatelessWidget {
  final String? expectedOutput;
  final RunOutcome? outcome;

  const ComparisonView({super.key, required this.expectedOutput, required this.outcome});

  static const _mono = TextStyle(fontFamily: 'monospace', fontSize: 13, height: 1.5);

  @override
  Widget build(BuildContext context) {
    final expected = outcome?.expectedOutput ?? expectedOutput;
    if (expected == null) {
      return _message(context.l10n.compareNoExpected);
    }
    final o = outcome;
    if (o == null) {
      return _message(context.l10n.compareBeforeRun);
    }
    if (o.status != 'SUCCESS') {
      return _message(context.l10n.compareStopped);
    }
    final diff = o.diff!;

    final header = o.passed
        ? context.l10n.compareMatches
        : [diff.summary(context.l10n), if (diff.detail(context.l10n) != null) diff.detail(context.l10n)!].join(' ');

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            header,
            style: TextStyle(
              color: o.passed ? const Color(0xFF6EE7B7) : const Color(0xFFFDBA74),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Table(
            columnWidths: const {0: FixedColumnWidth(36), 1: FlexColumnWidth(), 2: FlexColumnWidth()},
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(children: [
                const SizedBox(),
                _headerCell(context.l10n.compareExpected),
                _headerCell(context.l10n.compareYours),
              ]),
              for (final line in diff.lines) _row(line, context.l10n),
            ],
          ),
        ],
      ),
    );
  }

  TableRow _row(DiffLine line, AppLocalizations l) {
    final same = line.status == LineStatus.same;
    final bg = same ? Colors.transparent : const Color(0xFFF59E0B).withValues(alpha: 0.14);
    return TableRow(
      decoration: BoxDecoration(color: bg),
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: [
              Icon(same ? Icons.check_rounded : Icons.close_rounded,
                  size: 12, color: same ? Color(0xFF6EE7B7) : Color(0xFFFDBA74)),
              SizedBox(width: 2),
              Text('${line.number}', style: _mono.copyWith(fontSize: 11, color: Colors.white38)),
            ],
          ),
        ),
        _cell(line.expected, l, missingText: l.compareExtraLine, color: same ? Colors.white70 : Color(0xFF86EFAC)),
        _cell(line.actual, l, missingText: l.compareMissingLine, color: same ? Colors.white70 : const Color(0xFFFDBA74)),
      ],
    );
  }

  Widget _cell(String? text, AppLocalizations l, {required String missingText, required Color color}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: text == null
          ? Text(missingText, style: _mono.copyWith(color: Colors.white38, fontStyle: FontStyle.italic, fontSize: 12))
          // Spaces shown as · so a missing or extra space is visible.
          : Text(text.isEmpty ? l.compareEmptyLine : text.replaceAll(' ', '·'), style: _mono.copyWith(color: color)),
    );
  }

  Widget _headerCell(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(6, 0, 6, 6),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      );

  Widget _message(String text) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text(text, style: _mono.copyWith(color: const Color(0xFF888888))),
      );
}

/// TERMINAL / KARŞILAŞTIRMA tab button in the terminal header.
class PanelTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool attention;

  const PanelTab({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.attention = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF10B981) : Colors.white54;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: selected ? Colors.white.withValues(alpha: 0.06) : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 13),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1),
              ),
              // Small dot: there's a difference to look at (never moves
              // anything — always reserves its space).
              const SizedBox(width: 5),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: attention ? const Color(0xFFFDBA74) : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
