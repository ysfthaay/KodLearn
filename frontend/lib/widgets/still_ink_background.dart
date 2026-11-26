import 'dart:ui';

import 'package:flutter/material.dart';

/// One frozen frame of the orange-ink background video (6 s in, the calmest
/// frame: mostly dark purple, few bright streaks), 1280×720, ~150 KB.
///
/// Used in Sakin Mod / reduced motion instead of the 58 MB video, and as the
/// poster while the video loads in normal mode so there's no black flash.
class StillInkBackground extends StatelessWidget {
  static const asset = 'assets/images/orange-ink-still.jpg';

  /// How much black to lay over the frame, 0 (none) to 1 (black).
  final double darken;

  /// Soft blur so the fine ink detail doesn't draw the eye.
  final double blur;

  const StillInkBackground({super.key, this.darken = 0.0, this.blur = 0.0});

  @override
  Widget build(BuildContext context) {
    Widget image = Image.asset(
      asset,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      gaplessPlayback: true,
      // Until the image arrives, show the frame's own dark purple.
      frameBuilder: (context, child, frame, wasSyncLoaded) =>
          frame == null && !wasSyncLoaded ? const ColoredBox(color: Color(0xFF1E0F24)) : child,
    );
    if (blur > 0) {
      image = ClipRect(
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: blur, sigmaY: blur, tileMode: TileMode.clamp),
          child: image,
        ),
      );
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        image,
        if (darken > 0) ColoredBox(color: Colors.black.withValues(alpha: darken)),
      ],
    );
  }
}
