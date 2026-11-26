// Non-web builds and tests: no speech synthesis, so read-aloud stays hidden.
Future<bool> turkishVoiceAvailable() async => false;
void speak(String text, void Function() onDone) => onDone();
void stop() {}
