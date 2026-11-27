import 'package:flutter/material.dart';

import '../services/speech.dart';
import '../state/preferences.dart';
import '../l10n/languages.dart';

/// Speaker button that reads [text] aloud with the browser's Turkish voice.
/// Shown only when "Sesli okuma" is on AND the device has a Turkish voice
/// (decision 5: otherwise the button is hidden, not broken).
class ReadAloudButton extends StatelessWidget {
  final String id;
  final String text;
  final Color color;

  const ReadAloudButton({super.key, required this.id, required this.text, this.color = const Color(0xFFAF4C00)});

  @override
  Widget build(BuildContext context) {
    if (!PreferencesScope.of(context).readAloud) return const SizedBox.shrink();
    return FutureBuilder<bool>(
      future: TurkishSpeech.available,
      builder: (context, snap) {
        if (snap.data != true) return const SizedBox.shrink();
        return ValueListenableBuilder<String?>(
          valueListenable: TurkishSpeech.speakingId,
          builder: (context, speaking, _) {
            final active = speaking == id;
            return IconButton(
              tooltip: active ? context.l10n.readAloudStop : context.l10n.readAloud,
              onPressed: () => active ? TurkishSpeech.stop() : TurkishSpeech.speak(id, text),
              icon: Icon(active ? Icons.stop_circle_outlined : Icons.volume_up_rounded, size: 18),
              color: color,
              visualDensity: VisualDensity.compact,
            );
          },
        );
      },
    );
  }
}
