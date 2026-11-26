import 'package:flutter/foundation.dart';

import 'speech_stub.dart' if (dart.library.js_interop) 'speech_web.dart' as impl;

/// Read-aloud with the browser's Turkish voice (accessibility Phase 7).
/// Only one text is read at a time; [speakingId] says which.
class TurkishSpeech {
  TurkishSpeech._();

  static Future<bool>? _available;

  /// Whether this device has a Turkish voice. Checked once.
  static Future<bool> get available => _available ??= impl.turkishVoiceAvailable();

  /// Id of the text being read right now, or null.
  static final ValueNotifier<String?> speakingId = ValueNotifier(null);

  static void speak(String id, String text) {
    speakingId.value = id;
    impl.speak(cleanForSpeech(text), () {
      if (speakingId.value == id) speakingId.value = null;
    });
  }

  static void stop() {
    impl.stop();
    speakingId.value = null;
  }
}

/// Text as it should be spoken: no Markdown symbols, backticks or emoji;
/// code blocks are announced instead of spelled out.
String cleanForSpeech(String text) {
  return text
      .replaceAll(RegExp(r'```[\s\S]*?```'), ' (kod örneği) ')
      .replaceAll(RegExp(r'[`*_#>]+'), '')
      .replaceAll(RegExp(r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{FE0F}]', unicode: true), '')
      .replaceAll(RegExp(r'[ \t]+'), ' ')
      .trim();
}
