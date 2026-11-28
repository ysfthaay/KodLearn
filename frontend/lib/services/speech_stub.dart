// Non-web builds and tests: no speech synthesis, so read-aloud stays hidden.
Future<bool> voiceAvailable(String language) async => false;
void speak(String text, String language, void Function() onDone) => onDone();
void stop() {}
