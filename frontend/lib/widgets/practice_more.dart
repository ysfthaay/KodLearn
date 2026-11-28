import 'package:flutter/material.dart';

import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../theme/kod_palette.dart';
import 'lesson_checks.dart';

/// "One more" under a lesson exercise (docs/next-steps-plan.md, Phase 4):
/// a similar, gcc-verified exercise, a different one each time. Optional
/// and outside the lesson's progress.
class PracticeMore extends StatefulWidget {
  final List<LessonBlock> variations;
  final Widget Function(LessonBlock block, Key key) build;
  const PracticeMore({super.key, required this.variations, required this.build});

  @override
  State<PracticeMore> createState() => _PracticeMoreState();
}

class _PracticeMoreState extends State<PracticeMore> {
  /// How many have been asked for; the one shown is (asked - 1).
  int _asked = 0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = widget.variations.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_asked > 0) ...[
          const SizedBox(height: 10),
          Semantics(
            header: true,
            child: Text(
              l.practiceVariant((_asked - 1) % n + 1, n),
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: kod.accent),
            ),
          ),
          const SizedBox(height: 6),
          widget.build(widget.variations[(_asked - 1) % n], ValueKey('practice-$_asked')),
        ],
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => setState(() => _asked++),
            icon: const Icon(Icons.autorenew_rounded, size: 18),
            label: Text(l.practiceOneMore),
            style: TextButton.styleFrom(foregroundColor: kod.accent),
          ),
        ),
      ],
    );
  }
}

/// A practice variation as its exercise widget (no lesson progress).
Widget practiceBlock(LessonBlock b, Key key) => switch (b) {
      final PredictBlock b => LessonPredict(b, key: key),
      final FillGapBlock b => LessonFillGap(b, key: key),
      final SpotBugBlock b => LessonSpotBug(b, key: key),
      final QuizBlock b => LessonQuiz(b, key: key),
      _ => const SizedBox.shrink(),
    };
