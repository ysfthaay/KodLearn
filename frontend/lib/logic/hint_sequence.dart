/// Progressive hints (accessibility Phase 4): level 1 nudges, level 2 names
/// the line, level 3 says what's wrong there — never the code itself.
///
/// A sequence belongs to one version of the code. Editing the code starts a
/// fresh sequence at level 1, since earlier hints may no longer apply.
class HintSequence {
  static const maxLevel = 3;

  final List<String> _hints = [];
  int _level = 0;
  bool _hasMore = false;
  String? _code;

  int get level => _level;
  List<String> get hints => List.unmodifiable(_hints);

  /// True when the next request should continue this sequence.
  bool canContinue(String code) => _level > 0 && _hasMore && code == _code;

  /// The level to ask for next.
  int nextLevel(String code) => canContinue(code) ? _level + 1 : 1;

  /// Earlier hints to send along with a request for [level].
  List<String> previousFor(int level) => level == 1 ? const [] : List.of(_hints);

  void record({required String code, required int level, required String hint, required bool hasMore}) {
    if (level == 1) {
      _hints.clear();
      _code = code;
    }
    _hints.add(hint);
    _level = level;
    _hasMore = hasMore && level < maxLevel;
  }
}
