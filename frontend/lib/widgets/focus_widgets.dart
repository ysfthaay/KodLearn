import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/course_content.dart';
import '../data/problems.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import '../l10n/languages.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Odak Modu pieces for the dashboard (docs/accessibility-plan.md, Phase 2):
//   NextStepCard  one big card: the next unsolved problem and a start button
//   ResumeCard    "Kaldığın yerden devam et" — the latest unfinished draft
// ─────────────────────────────────────────────────────────────────────────────

Color get _kAccent => kod.accent;
Color get _kAccentLight => kod.accentLight;
Color get _kText => kod.ink;
Color get _kSubtitle => kod.inkMuted;

Color _difficultyColor(String d) => switch (d) {
      'Kolay' => const Color(0xFF10B981),
      'Orta' => const Color(0xFFF59E0B),
      'Zor' => const Color(0xFFEF4444),
      _ => Colors.grey,
    };

/// "Last edited" style date in the app's language: 26 Kas 14:30 / Nov 26, 14:30.
String formatShortDate(BuildContext context, DateTime d) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return '${DateFormat.MMMd(locale).format(d)}, ${DateFormat.Hm(locale).format(d)}';
}

/// Just the day, in the app's language: 26 Kas / Nov 26.
String formatShortDay(BuildContext context, DateTime d) =>
    DateFormat.MMMd(Localizations.localeOf(context).toLanguageTag()).format(d);

class NextStepCard extends StatelessWidget {
  /// Null when every reachable problem is solved.
  final CourseProblem? problem;

  /// True when the learner already has a draft for this problem.
  final bool hasDraft;
  final VoidCallback? onStart;

  /// Solved / total problems in the next problem's chapter.
  final int chapterDone;
  final int chapterTotal;

  const NextStepCard({
    super.key,
    required this.problem,
    required this.hasDraft,
    required this.onStart,
    this.chapterDone = 0,
    this.chapterTotal = 0,
  });

  // Sits directly in the dashboard's white panel: no border or shadow of
  // its own (a card inside a card looked boxed in), full width.
  @override
  Widget build(BuildContext context) {
    final p = problem;
    return SizedBox(
      width: double.infinity,
      child: p == null ? _allDone(context) : _next(context, p),
    );
  }

  Widget _allDone(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.emoji_events_rounded, color: Color(0xFFF59E0B), size: 36),
        const SizedBox(height: 10),
        Semantics(
          header: true,
          child: Text(context.l10n.allOpenSolved,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _kText)),
        ),
        const SizedBox(height: 6),
        Text(
          context.l10n.allOpenSolvedBody,
          style: TextStyle(fontSize: 14, color: _kSubtitle, height: PreferencesScope.readingHeight(context, 1.5)),
        ),
      ],
    );
  }

  Widget _next(BuildContext context, CourseProblem p) {
    final chapter = kCourseContent[p.chapterIndex].title;
    final diffColor = _difficultyColor(p.difficulty);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.nextStepBadge,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _kAccent, letterSpacing: 1)),
        const SizedBox(height: 8),
        Semantics(
          header: true,
          child: Text(p.title, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: _kText)),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            _chip(chapter, _kSubtitle),
            _chip(p.topic, _kSubtitle),
            _chip(difficultyLabel(context.l10n, p.difficulty), diffColor),
          ],
        ),
        const SizedBox(height: 14),
        Text(p.summary,
            style: TextStyle(fontSize: 15, color: _kText, height: PreferencesScope.readingHeight(context, 1.5))),
        const SizedBox(height: 22),
        Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
          height: 52,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [_kAccent, _kAccentLight]),
              borderRadius: BorderRadius.circular(14),
            ),
            child: FilledButton.icon(
              onPressed: onStart,
              icon: Icon(hasDraft ? Icons.play_circle_rounded : Icons.play_arrow_rounded),
              label: Text(hasDraft ? context.l10n.continueAction : context.l10n.start,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 28),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ),
        ),
        if (chapterTotal > 0) ...[
          const SizedBox(height: 24),
          Divider(height: 1, color: _kText.withValues(alpha: 0.08)),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(context.l10n.chapterProgressShort,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _kSubtitle)),
              const Spacer(),
              Text('$chapterDone/$chapterTotal',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _kAccent)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: chapterDone / chapterTotal,
              minHeight: 6,
              backgroundColor: _kAccent.withValues(alpha: 0.12),
              valueColor: AlwaysStoppedAnimation<Color>(_kAccent),
              semanticsLabel: context.l10n.chapterProgressLabel(chapterDone, chapterTotal),
            ),
          ),
        ],
      ],
    );
  }

  Widget _chip(String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
      );
}

class ResumeCard extends StatelessWidget {
  final CourseProblem problem;
  final DateTime? updatedAt;
  final VoidCallback onTap;
  final bool compact;

  const ResumeCard({super.key, required this.problem, required this.updatedAt, required this.onTap, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final when = updatedAt == null ? '' : ' · ${formatShortDate(context, updatedAt!)}';
    return Material(
      color: _kAccent.withValues(alpha: 0.06),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: _kAccent.withValues(alpha: 0.25)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              if (!compact) ...[
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _kAccent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.history_rounded, color: _kAccent, size: 20),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l10n.resumeTitle,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _kText)),
                    const SizedBox(height: 2),
                    Text('${problem.title}$when', style: TextStyle(fontSize: 12, color: _kSubtitle)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (!compact)
                Text(context.l10n.continueAction, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _kAccent)),
              Icon(Icons.chevron_right_rounded, color: _kAccent),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Editor navbar pieces
// ─────────────────────────────────────────────────────────────────────────────

/// The focus timer as a calm navbar chip. Shows whole minutes; all actions
/// are in its menu, so nothing starts, pauses or stops by surprise.
class FocusTimerChip extends StatelessWidget {
  final FocusTimerView timer;
  final void Function(String action) onAction;

  const FocusTimerChip({super.key, required this.timer, required this.onAction});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (String label, IconData icon, bool active) = switch (timer.phase) {
      'work' when timer.paused => (l.timerPaused(timer.minutesLeft), Icons.pause_circle_outline_rounded, true),
      'work' => (l.timerFocus(timer.minutesLeft), Icons.timer_outlined, true),
      'workDone' => (l.timerBreakTime, Icons.self_improvement_rounded, true),
      'rest' => (l.timerBreak(timer.minutesLeft), Icons.self_improvement_rounded, true),
      _ => (l.timerFocus(timer.workMinutes), Icons.timer_outlined, false),
    };
    final items = <(String, String)>[
      if (timer.phase == 'idle') ('start', l.timerStart(timer.workMinutes)),
      if (timer.phase == 'work' && !timer.paused) ('pause', l.timerPause),
      if (timer.phase == 'work' && timer.paused) ('resume', l.continueAction),
      if (timer.phase == 'workDone') ('rest', l.timerStartBreak(timer.restMinutes)),
      if (timer.phase == 'work') ('stop', l.timerFinish),
      if (timer.phase == 'workDone') ('stop', l.timerSkipBreak),
      if (timer.phase == 'rest') ('stop', l.timerEndBreak),
    ];
    return PopupMenuButton<String>(
      tooltip: l.setFocusTimer,
      onSelected: onAction,
      itemBuilder: (_) => [for (final (value, text) in items) PopupMenuItem(value: value, child: Text(text))],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: _kAccent.withValues(alpha: active ? 0.12 : 0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _kAccent.withValues(alpha: active ? 0.5 : 0.25), width: 1.2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: _kAccent, size: 16),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: _kAccent, fontWeight: FontWeight.w700, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

/// What [FocusTimerChip] needs to know, kept free of the timer class so the
/// chip is easy to test.
class FocusTimerView {
  final String phase; // idle | work | workDone | rest
  final bool paused;
  final int minutesLeft;
  final int workMinutes;
  final int restMinutes;
  const FocusTimerView({
    required this.phase,
    required this.paused,
    required this.minutesLeft,
    required this.workMinutes,
    required this.restMinutes,
  });
}

/// Shown in the editor navbar while Koda's panel is hidden. A dot means
/// Koda wrote something new since the panel was hidden.
class KodaToggleButton extends StatelessWidget {
  final bool unread;
  final VoidCallback onTap;
  const KodaToggleButton({super.key, required this.unread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: unread ? context.l10n.kodaShowUnread : context.l10n.kodaShow,
      excludeSemantics: true,
      child: Material(
        color: _kAccent.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: _kAccent.withValues(alpha: 0.4), width: 1.2),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.chat_bubble_outline_rounded, color: _kAccent, size: 16),
                const SizedBox(width: 6),
                Text('Koda', style: TextStyle(color: _kAccent, fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(width: 6),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: unread ? const Color(0xFFEF4444) : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Two dashboard rows (resume, review) side by side with the same height
/// when there's room, then without their icon and trailing action word (the
/// whole row is the button); stacked on narrow screens or with large text. A single
/// row fills the width.
class PairedCards extends StatelessWidget {
  /// Each builds its card; the flag says it sits beside another.
  final List<Widget Function(bool compact)> children;
  const PairedCards({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();
    if (children.length == 1) return children.first(false);
    return LayoutBuilder(builder: (context, box) {
      final scale = MediaQuery.textScalerOf(context).scale(1);
      if (box.maxWidth < 400 * scale) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [children[0](false), const SizedBox(height: 12), children[1](false)],
        );
      }
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [Expanded(child: children[0](true)), const SizedBox(width: 12), Expanded(child: children[1](true))],
        ),
      );
    });
  }
}
