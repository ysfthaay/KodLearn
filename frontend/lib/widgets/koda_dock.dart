import 'package:flutter/material.dart';

import '../l10n/languages.dart';
import '../theme/kod_palette.dart';
import 'koda_avatar.dart';

// Tucking Koda away: the panel shrinks into the bottom-right corner while the
// editor takes its room, and Koda pops up there in a round bubble. Tapping
// the bubble plays it backwards. Both follow one animation, [tucked]:
// 0 = the panel is open, 1 = only the bubble is left.

/// The room the Koda panel takes in the editor's row.
class KodaPanelSlot extends StatelessWidget {
  final Animation<double> tucked;
  final double width;
  final EdgeInsets margin;
  final Widget child;
  const KodaPanelSlot({super.key, required this.tucked, required this.width, required this.margin, required this.child});

  @override
  Widget build(BuildContext context) {
    final full = width + margin.horizontal;
    return AnimatedBuilder(
      animation: tucked,
      child: child,
      builder: (context, child) {
        final t = tucked.value;
        if (t >= 1) return const SizedBox.shrink();
        // The panel goes in the first three quarters; the bubble takes over after.
        final shrink = Curves.easeInOutCubic.transform((t / 0.75).clamp(0.0, 1.0));
        final fade = Curves.easeIn.transform((t / 0.7).clamp(0.0, 1.0));
        return SizedBox(
          width: full * (1 - shrink),
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.centerRight,
              minWidth: full,
              maxWidth: full,
              child: Padding(
                padding: margin,
                child: Opacity(
                  opacity: 1 - fade,
                  child: Transform.scale(scale: 1 - 0.82 * shrink, alignment: Alignment.bottomRight, child: child),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Koda in a round bubble, bottom right, while the panel is tucked away.
class KodaBubble extends StatelessWidget {
  final Animation<double> tucked;
  final KodaMood mood;
  final bool unread;
  final VoidCallback onTap;
  const KodaBubble({super.key, required this.tucked, required this.mood, required this.unread, required this.onTap});

  static const size = 68.0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AnimatedBuilder(
      animation: tucked,
      builder: (context, child) {
        final appear = ((tucked.value - 0.55) / 0.45).clamp(0.0, 1.0);
        if (appear == 0) return const SizedBox.shrink();
        return Transform.scale(
          scale: Curves.easeOutBack.transform(appear),
          alignment: Alignment.center,
          child: Opacity(opacity: appear.clamp(0.0, 1.0), child: child),
        );
      },
      child: Semantics(
        button: true,
        label: unread ? l.kodaShowUnread : l.kodaShow,
        excludeSemantics: true,
        child: Tooltip(
          message: l.kodaShow,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Material(
                color: kod.surface,
                shape: CircleBorder(side: BorderSide(color: kod.accent.withValues(alpha: 0.55), width: 2)),
                elevation: 8,
                shadowColor: kod.accent.withValues(alpha: 0.45),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  child: SizedBox.square(
                    dimension: size,
                    child: Center(child: KodaAvatar(mood: mood, size: size - 6)),
                  ),
                ),
              ),
              if (unread)
                Positioned(
                  right: 2,
                  top: 2,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      shape: BoxShape.circle,
                      border: Border.all(color: kod.surface, width: 2.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
