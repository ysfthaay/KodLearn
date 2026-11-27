import 'package:flutter/foundation.dart';

import 'speech_stub.dart' if (dart.library.js_interop) 'speech_web.dart' as impl;

/// Read-aloud with the browser's voice for the app's language
/// (accessibility Phase 7; voices per language: i18n Phase 3).
/// Only one text is read at a time; [speakingId] says which.
class ReadAloudSpeech {
  ReadAloudSpeech._();

  static final Map<String, Future<bool>> _available = {};

  /// Whether this device has a voice for [language] ('tr', 'en' or 'de').
  /// Checked once per language.
  static Future<bool> available(String language) =>
      _available[language] ??= impl.voiceAvailable(language);

  /// Id of the text being read right now, or null.
  static final ValueNotifier<String?> speakingId = ValueNotifier(null);

  static void speak(String id, String text, String language, {required String codeLabel}) {
    _run++;
    speakingPart.value = null;
    speakingId.value = id;
    impl.speak(cleanForSpeech(text, codeLabel: codeLabel), language, () {
      if (speakingId.value == id) speakingId.value = null;
    });
  }

  /// Which part of [speakingId] is being read (index into the parts given to
  /// [speakParts]), so the page can highlight it (lessons plan, Phase 5).
  static final ValueNotifier<int?> speakingPart = ValueNotifier(null);
  static int _run = 0;

  /// Reads [parts] one after another, updating [speakingPart] as it goes.
  static void speakParts(String id, List<String> parts, String language, {required String codeLabel}) {
    final run = ++_run;
    speakingId.value = id;
    void next(int i) {
      if (run != _run || speakingId.value != id) return;
      if (i >= parts.length) {
        speakingPart.value = null;
        speakingId.value = null;
        return;
      }
      speakingPart.value = i;
      impl.speak(cleanForSpeech(parts[i], codeLabel: codeLabel), language, () => next(i + 1));
    }

    next(0);
  }

  static void stop() {
    _run++;
    impl.stop();
    speakingPart.value = null;
    speakingId.value = null;
  }
}

/// Text as it should be spoken: no Markdown symbols, backticks or emoji;
/// code blocks are announced as [codeLabel] instead of spelled out.
String cleanForSpeech(String text, {String codeLabel = 'kod örneği'}) {
  return text
      .replaceAll(RegExp(r'```[\s\S]*?```'), ' ($codeLabel) ')
      .replaceAll(RegExp(r'[`*_#>]+'), '')
      .replaceAll(RegExp(r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{FE0F}]', unicode: true), '')
      .replaceAll(RegExp(r'[ \t]+'), ' ')
      .trim();
}
