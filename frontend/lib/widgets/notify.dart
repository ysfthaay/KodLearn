import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../state/preferences.dart';

/// What kind of message this is — decides colour, icon, and whether the
/// learner's "Bilgi mesajları" setting can mute it.
enum MessageKind {
  /// Something the learner didn't ask about (e.g. "Son oturum …").
  /// Hidden unless "Bilgi mesajları" is on.
  info,

  /// Confirms something the learner just did. Always shown.
  success,

  /// Something went wrong. Always shown, and stays a little longer.
  error,
}

/// The one way KodLearn shows a passing message: same place (bottom centre),
/// same look, same timing on every page, so messages are predictable.
void showMessage(BuildContext context, String text, {MessageKind kind = MessageKind.info}) {
  if (kind == MessageKind.info && !appPreferences.prefs.showToasts) return;
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;

  final (IconData icon, Color color) = switch (kind) {
    MessageKind.info => (Icons.info_outline_rounded, const Color(0xFFFFB680)),
    MessageKind.success => (Icons.check_circle_outline_rounded, const Color(0xFF6EE7B7)),
    MessageKind.error => (Icons.error_outline_rounded, const Color(0xFFFCA5A5)),
  };
  final screenWidth = MediaQuery.sizeOf(context).width;

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      width: math.min(480, screenWidth - 32),
      backgroundColor: const Color(0xFF1A1A1A),
      duration: Duration(seconds: kind == MessageKind.error ? 6 : 4),
      showCloseIcon: true,
      closeIconColor: Colors.white70,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: color.withValues(alpha: 0.6), width: 1.2),
      ),
      content: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.4)),
          ),
        ],
      ),
    ));
}
