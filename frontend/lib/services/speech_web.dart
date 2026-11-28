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

/// BCP 47 tag the utterance is spoken in, per app language.
const _tags = {'tr': 'tr-TR', 'en': 'en-US', 'de': 'de-DE'};

/// A voice for [language]: the exact regional one if there is one
/// (en-US), otherwise any voice of that language (en-GB).
_Voice? _voiceFor(String language) {
  final synth = _synth;
  if (synth == null) return null;
  final voices = synth.getVoices().toDart;
  final tag = (_tags[language] ?? language).toLowerCase();
  for (final v in voices) {
    if (v.lang.toLowerCase().replaceAll('_', '-') == tag) return v;
  }
  for (final v in voices) {
    if (v.lang.toLowerCase().startsWith(language)) return v;
  }
  return null;
}

/// Browsers load voices lazily, so look for one for up to ~2 s.
Future<bool> voiceAvailable(String language) async {
  for (var i = 0; i < 10; i++) {
    if (_voiceFor(language) != null) return true;
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
  return false;
}

void speak(String text, String language, void Function() onDone) {
  final synth = _synth;
  final voice = _voiceFor(language);
  if (synth == null || voice == null) {
    onDone();
    return;
  }
  synth.cancel();
  final u = _Utterance(text)
    ..lang = _tags[language] ?? language
    ..voice = voice
    ..rate = 0.95;
  void done(JSObject _) => onDone();
  u.onend = done.toJS;
  u.onerror = done.toJS;
  synth.speak(u);
}

void stop() => _synth?.cancel();
