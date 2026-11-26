import 'package:flutter/material.dart';

/// KodLearn's colours in one place, as a light and a dark version of the
/// same template (warm brown-black, white surfaces, the orange accent).
///
/// Light reproduces the original hard-coded colours exactly. Dark takes its
/// background from the ink video's dark brown, and nudges the accent a touch
/// brighter so orange text stays readable on dark surfaces.
///
/// Read it anywhere through the top-level [kod]; the app builder swaps it
/// when the theme changes and rebuilds the tree (see main.dart).
class KodPalette {
  final Brightness brightness;

  /// Page background.
  final Color bg;

  /// Cards, panels, dialogs.
  final Color surface;

  /// Quiet fills inside surfaces (chips, table heads, hint bubbles).
  final Color surfaceMuted;

  /// Warm tinted fill (hint bubble, highlighted rows).
  final Color surfaceTint;

  /// Main text.
  final Color ink;

  /// Secondary text.
  final Color inkMuted;

  /// Brand orange, for fills, borders and accent text.
  final Color accent;
  final Color accentLight;

  /// Text and icons placed on the accent (buttons).
  final Color onAccent;

  final Color success;
  final Color warning;
  final Color danger;

  /// Calm amber for normal setbacks (Phase 6).
  final Color gentle;

  /// Empty heatmap cell.
  final Color heatEmpty;

  const KodPalette({
    required this.brightness,
    required this.bg,
    required this.surface,
    required this.surfaceMuted,
    required this.surfaceTint,
    required this.ink,
    required this.inkMuted,
    required this.accent,
    required this.accentLight,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.danger,
    required this.gentle,
    required this.heatEmpty,
  });

  bool get isDark => brightness == Brightness.dark;

  static const light = KodPalette(
    brightness: Brightness.light,
    bg: Color(0xFFE3E2E2),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFF4ECE6),
    surfaceTint: Color(0xFFFFF4E5),
    ink: Color(0xFF111111),
    inkMuted: Color(0xAA000000),
    accent: Color(0xFFAF4C00),
    accentLight: Color(0xFFD65C00),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF0F8F63), // darker than the original #10B981 so it reads on white (4.1:1)
    warning: Color(0xFFF59E0B),
    danger: Color(0xFFEF4444),
    gentle: Color(0xFFB45309),
    heatEmpty: Color(0xFFEEEEEE),
  );

  static const dark = KodPalette(
    brightness: Brightness.dark,
    bg: Color(0xFF14110F),
    surface: Color(0xFF221C18),
    surfaceMuted: Color(0xFF2C2420),
    surfaceTint: Color(0xFF33251B),
    ink: Color(0xFFF2ECE6),
    inkMuted: Color(0xB3F2ECE6),
    accent: Color(0xFFDB6E2C),
    accentLight: Color(0xFFE8833F),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF34D399),
    warning: Color(0xFFFBBF24),
    danger: Color(0xFFF87171),
    gentle: Color(0xFFF59E0B),
    heatEmpty: Color(0xFF2E2622),
  );
}

/// The palette in use. Set by the app builder before the tree builds.
KodPalette kod = KodPalette.light;

/// Marks every element below [context] for rebuild, keeping all state.
/// Used once when the theme flips, so widgets that read [kod] (including
/// const ones) pick up the new colours without losing what's on screen.
void rebuildAllChildren(BuildContext context) {
  void rebuild(Element el) {
    el.markNeedsBuild();
    el.visitChildren(rebuild);
  }

  (context as Element).visitChildren(rebuild);
}
