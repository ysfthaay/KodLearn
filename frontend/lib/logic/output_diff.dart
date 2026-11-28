import '../data/content_translation.dart';
import '../l10n/app_localizations.dart';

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
  String summary(AppLocalizations l) {
    if (noOutput) return l.diffNoOutput;
    final first = firstDifference;
    if (first == null) return l.diffSlightly;

    final total = changedCount + missingCount + extraCount;
    final parts = <String>[];
    if (changedCount == 1) {
      parts.add(l.diffOneLine(_lineOf(LineStatus.changed)));
    } else if (changedCount > 1) {
      parts.add(l.diffManyLines(changedCount, _lineOf(LineStatus.changed)));
    }
    if (missingCount > 0) parts.add(l.diffMissing(missingCount));
    if (extraCount > 0) parts.add(l.diffExtra(extraCount));
    return (total == 1 ? l.diffAlmost : '') + parts.join(' ');
  }

  /// For the first changed line: what exactly differs, e.g.
  /// `7. karakterde boşluk eksik.` Null when there's nothing to add.
  String? detail(AppLocalizations l) {
    final first = firstDifference;
    if (first == null || first.status != LineStatus.changed) return null;
    return describeLineDifference(first.expected!, first.actual!, l);
  }

  int _lineOf(LineStatus s) => lines.firstWhere((l) => l.status == s).number;
}

/// Explains the first difference between two lines in plain words.
/// Compares with whitespace collapsed and case ignored, like the grader.
String describeLineDifference(String expected, String actual, AppLocalizations l) {
  final e = _collapse(expected);
  final a = _collapse(actual);
  final el = _lower(e);
  final al = _lower(a);
  var i = 0;
  while (i < el.length && i < al.length && el[i] == al[i]) {
    i++;
  }
  final col = i + 1;
  String quote(String s) => s == ' ' ? l.diffSpaceWord : '"$s"';
  if (i >= el.length) return l.diffExtraAtEnd(quote(a.substring(i)));
  if (i >= al.length) return l.diffMissingAtEnd(quote(e.substring(i)));
  final ec = e[i];
  final ac = a[i];
  if (ec == ' ') return l.diffMissingSpace(col);
  if (ac == ' ') return l.diffExtraSpace(col);
  return l.diffWrongChar(col, quote(ec), quote(ac));
}

List<String> _splitLines(String s) {
  final lines = s.replaceAll('\r\n', '\n').replaceAll('\r', '\n').split('\n');
  // A trailing newline (or several) isn't an extra empty line.
  while (lines.isNotEmpty && lines.last.trim().isEmpty) {
    lines.removeLast();
  }
  return lines;
}

String _collapse(String s) => s.replaceAll(RegExp(r'\s+'), ' ').trim();

// Lower case the way the grader does it: Turkish maps I → ı and İ → i;
// English and German don't (else "FILE" and "file" would differ).
String _lower(String s) => contentLanguage == 'tr'
    ? s.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase()
    : s.toLowerCase();

String _norm(String s) => _lower(_collapse(s));
