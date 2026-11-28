import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Lexend, the reading-friendly font (SIL Open Font License, see
/// assets/fonts/Lexend-OFL.txt). Covers all Turkish letters.
///
/// Deliberately NOT declared under `fonts:` in pubspec.yaml: on the web those
/// download at startup for everyone. Here the ~400 KB loads only once a
/// learner turns the setting on.
class ReadingFont {
  ReadingFont._();

  static const family = 'Lexend';

  /// Becomes true once the font is ready to use.
  static final ValueNotifier<bool> loaded = ValueNotifier(false);

  static Future<void>? _loading;

  static Future<void> ensureLoaded() => _loading ??= _load();

  static Future<void> _load() async {
    try {
      final loader = FontLoader(family);
      for (final weight in const ['Regular', 'Medium', 'SemiBold', 'Bold']) {
        loader.addFont(rootBundle.load('assets/fonts/Lexend-$weight.ttf'));
      }
      await loader.load();
      loaded.value = true;
    } catch (e) {
      debugPrint('Reading font failed to load: $e');
      _loading = null; // allow a retry next time the setting is applied
    }
  }
}
