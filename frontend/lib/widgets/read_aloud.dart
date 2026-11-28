import 'package:flutter/material.dart';

import '../services/speech.dart';
import '../state/preferences.dart';
import '../l10n/languages.dart';

/// Speaker button that reads [text] aloud with the browser's voice for the
/// app's language. Shown only when "Sesli okuma" is on AND the device has a
/// voice for that language (decision 5: otherwise the button is hidden, not
/// broken).
class ReadAloudButton extends StatelessWidget {
  final String id;
  final String text;
  final Color color;

  /// When given, read part by part and highlight the part being read.
  final List<String>? parts;

  const ReadAloudButton({super.key, required this.id, required this.text, this.parts, this.color = const Color(0xFFAF4C00)});

  @override
  Widget build(BuildContext context) {
    if (!PreferencesScope.of(context).readAloud) return const SizedBox.shrink();
    final language = currentLanguage(context);
    return FutureBuilder<bool>(
      future: ReadAloudSpeech.available(language),
      builder: (context, snap) {
        if (snap.data != true) return const SizedBox.shrink();
        return ValueListenableBuilder<String?>(
          valueListenable: ReadAloudSpeech.speakingId,
          builder: (context, speaking, _) {
            final active = speaking == id;
            return IconButton(
              tooltip: active ? context.l10n.readAloudStop : context.l10n.readAloud,
              onPressed: () => active
                  ? ReadAloudSpeech.stop()
                  : parts != null
                      ? ReadAloudSpeech.speakParts(id, parts!, language, codeLabel: context.l10n.readAloudCodeExample)
                      : ReadAloudSpeech.speak(id, text, language, codeLabel: context.l10n.readAloudCodeExample),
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
