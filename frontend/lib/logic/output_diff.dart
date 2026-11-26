// ─────────────────────────────────────────────────────────────────────────────
// Expected vs actual output, line by line, explained in plain Turkish.
//
// Lines are compared the way the backend grader compares whole outputs:
// runs of whitespace count as one space, leading/trailing spaces don't
// matter, and upper/lower case doesn't matter (Turkish-aware). So a line is
// only marked as different when it really is — the same differences the
// grader forgives are never flagged here.
// ─────────────────────────────────────────────────────────────────────────────

enum LineStatus { same, changed, missing, extra }

class DiffLine {
  /// 1-based line number.
  final int number;
  final String? expected;
  final String? actual;
  final LineStatus status;

  const DiffLine(this.number, this.expected, this.actual, this.status);
}

class OutputDiff {
  final List<DiffLine> lines;
  final bool noOutput;

  const OutputDiff._(this.lines, {required this.noOutput});

  factory OutputDiff.compare(String expected, String actual) {
    final e = _splitLines(expected);
    final a = _splitLines(actual);
    final out = <DiffLine>[];
    final n = e.length > a.length ? e.length : a.length;
    for (var i = 0; i < n; i++) {
      final ex = i < e.length ? e[i] : null;
      final ac = i < a.length ? a[i] : null;
      final LineStatus status;
      if (ex == null) {
        status = LineStatus.extra;
      } else if (ac == null) {
        status = LineStatus.missing;
      } else {
        status = _norm(ex) == _norm(ac) ? LineStatus.same : LineStatus.changed;
      }
      out.add(DiffLine(i + 1, ex, ac, status));
    }
    return OutputDiff._(out, noOutput: a.isEmpty);
  }

  int _count(LineStatus s) => lines.where((l) => l.status == s).length;
  int get changedCount => _count(LineStatus.changed);
  int get missingCount => _count(LineStatus.missing);
  int get extraCount => _count(LineStatus.extra);
  bool get hasDifferences => noOutput || changedCount + missingCount + extraCount > 0;

  DiffLine? get firstDifference {
    for (final l in lines) {
      if (l.status != LineStatus.same) return l;
    }
    return null;
  }

  /// One short sentence: where the output is wrong.
  String summary() {
    if (noOutput) return 'Programın hiçbir şey yazdırmadı.';
    final first = firstDifference;
    if (first == null) return 'Çıktın beklenenden biraz farklı.';

    final total = changedCount + missingCount + extraCount;
    final parts = <String>[];
    if (changedCount == 1) {
      parts.add('${_lineOf(LineStatus.changed)}. satırda fark var.');
    } else if (changedCount > 1) {
      parts.add('$changedCount satırda fark var, ilki ${_lineOf(LineStatus.changed)}. satırda.');
    }
    if (missingCount > 0) parts.add('Çıktında $missingCount satır eksik.');
    if (extraCount > 0) parts.add('Çıktında fazladan $extraCount satır var.');
    return (total == 1 ? 'Neredeyse! ' : '') + parts.join(' ');
  }

  /// For the first changed line: what exactly differs, e.g.
  /// `7. karakterde boşluk eksik.` Null when there's nothing to add.
  String? detail() {
    final first = firstDifference;
    if (first == null || first.status != LineStatus.changed) return null;
    return describeLineDifference(first.expected!, first.actual!);
  }

  int _lineOf(LineStatus s) => lines.firstWhere((l) => l.status == s).number;
}

/// Explains the first difference between two lines in plain words.
/// Compares with whitespace collapsed and case ignored, like the grader.
String describeLineDifference(String expected, String actual) {
  final e = _collapse(expected);
  final a = _collapse(actual);
  final el = _lower(e);
  final al = _lower(a);
  var i = 0;
  while (i < el.length && i < al.length && el[i] == al[i]) {
    i++;
  }
  final col = i + 1;
  if (i >= el.length) {
    return 'Satırın sonunda fazladan ${_quote(a.substring(i))} var.';
  }
  if (i >= al.length) {
    return 'Satırın sonunda ${_quote(e.substring(i))} eksik.';
  }
  final ec = e[i];
  final ac = a[i];
  if (ec == ' ') return '$col. karakterde boşluk eksik.';
  if (ac == ' ') return '$col. karakterde fazladan boşluk var.';
  return '$col. karakterde ${_quote(ec)} yerine ${_quote(ac)} var.';
}

String _quote(String s) => s == ' ' ? 'boşluk' : '"$s"';

List<String> _splitLines(String s) {
  final lines = s.replaceAll('\r\n', '\n').replaceAll('\r', '\n').split('\n');
  // A trailing newline (or several) isn't an extra empty line.
  while (lines.isNotEmpty && lines.last.trim().isEmpty) {
    lines.removeLast();
  }
  return lines;
}

String _collapse(String s) => s.replaceAll(RegExp(r'\s+'), ' ').trim();

// Turkish-aware lower case: I → ı and İ → i, then the rest.
String _lower(String s) => s.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase();

String _norm(String s) => _lower(_collapse(s));
