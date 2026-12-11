import 'package:flutter/material.dart';

import '../state/preferences.dart';
import '../theme/kod_palette.dart';

/// How Koda looks right now (tool/koda/koda.py renders each one).
enum KodaMood {
  neutral,

  /// A passed problem, a finished lesson.
  happy,

  /// Writing an answer, grading a run.
  thinking,

  /// Compiler error help is showing.
  hmm,
}

/// Koda's face in a soft round tile. Decorative: the name "Koda" is always
/// written next to it, so screen readers skip it.
class KodaAvatar extends StatelessWidget {
  final KodaMood mood;
  final double size;
  const KodaAvatar({super.key, this.mood = KodaMood.neutral, this.size = 36});

  static String asset(KodaMood mood) => 'assets/koda/koda_face_${mood.name}.png';

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      asset(mood),
      key: ValueKey(mood),
      width: size,
      height: size,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
      gaplessPlayback: true,
    );
    final calm = PreferencesScope.reduceMotionOf(context);
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: kod.surfaceTint,
          border: Border.all(color: kod.accent.withValues(alpha: 0.35)),
        ),
        child: calm ? image : AnimatedSwitcher(duration: const Duration(milliseconds: 220), child: image),
      ),
    );
  }
}
