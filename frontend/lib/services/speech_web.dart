import 'dart:async';
import 'dart:js_interop';

// The browser's built-in speech synthesis (Web Speech API). Free and
// private: text never leaves the device (decision 5).

@JS('speechSynthesis')
external _SpeechSynthesis? get _synth;

extension type _SpeechSynthesis._(JSObject _) implements JSObject {
  external JSArray<_Voice> getVoices();
  external void speak(_Utterance utterance);
  external void cancel();
}

extension type _Voice._(JSObject _) implements JSObject {
  external String get lang;
}

@JS('SpeechSynthesisUtterance')
extension type _Utterance._(JSObject _) implements JSObject {
  external factory _Utterance(String text);
  external set lang(String value);
  external set voice(_Voice value);
  external set rate(num value);
  external set onend(JSFunction handler);
  external set onerror(JSFunction handler);
}

_Voice? _turkish() {
  final synth = _synth;
  if (synth == null) return null;
  for (final v in synth.getVoices().toDart) {
    if (v.lang.toLowerCase().startsWith('tr')) return v;
  }
  return null;
}

/// Browsers load voices lazily, so look for a Turkish one for up to ~2 s.
Future<bool> turkishVoiceAvailable() async {
  for (var i = 0; i < 10; i++) {
    if (_turkish() != null) return true;
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
  return false;
}

void speak(String text, void Function() onDone) {
  final synth = _synth;
  final voice = _turkish();
  if (synth == null || voice == null) {
    onDone();
    return;
  }
  synth.cancel();
  final u = _Utterance(text)
    ..lang = 'tr-TR'
    ..voice = voice
    ..rate = 0.95;
  void done(JSObject _) => onDone();
  u.onend = done.toJS;
  u.onerror = done.toJS;
  synth.speak(u);
}

void stop() => _synth?.cancel();
