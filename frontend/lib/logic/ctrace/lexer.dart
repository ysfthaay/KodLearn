// Trace your own code (docs/next-steps-plan.md, Phase 6): the tokens of a
// small C program. Preprocessor lines are handled here too: the usual
// #include lines are accepted and simple `#define NAME value` macros are
// substituted; anything else is "not supported yet".

/// Something the tracer can't handle (yet). [line] is 1-based, or 0.
class TraceUnsupported implements Exception {
  /// What isn't supported, written as C (`union`, `goto`, `realloc()`) so
  /// it reads the same in every language; for [syntax], the parser's words.
  final String what;
  final int line;

  /// The code doesn't compile (gcc would say why); not a missing feature.
  final bool syntax;
  const TraceUnsupported(this.what, [this.line = 0]) : syntax = false;
  const TraceUnsupported.syntax(this.what, [this.line = 0]) : syntax = true;
  @override
  String toString() => line > 0 ? 'line $line: $what' : what;
}

enum Tok { ident, keyword, intLit, floatLit, charLit, string, punct, eof }

class Token {
  final Tok kind;
  final String text;
  final int line;

  /// The value of number, char and string literals.
  final Object? value;

  /// Literal suffix flags: `u`, `l`, `f`.
  final String suffix;
  const Token(this.kind, this.text, this.line, {this.value, this.suffix = ''});
  @override
  String toString() => '$kind($text)@$line';
}

const _keywords = {
  'auto', 'break', 'case', 'char', 'const', 'continue', 'default', 'do', 'double', 'else', 'enum', 'extern', 'float', 'for',
  'goto', 'if', 'inline', 'int', 'long', 'register', 'return', 'short', 'signed', 'sizeof', 'static', 'struct', 'switch',
  'typedef', 'union', 'unsigned', 'void', 'volatile', 'while', '_Bool', 'bool',
};

const _headers = {'stdio.h', 'stdlib.h', 'string.h', 'math.h', 'ctype.h', 'stdbool.h', 'limits.h'};

// Longest first.
const _puncts = [
  '<<=', '>>=', '...', '->', '++', '--', '<<', '>>', '<=', '>=', '==', '!=', '&&', '||', '+=', '-=', '*=', '/=', '%=',
  '&=', '|=', '^=', '+', '-', '*', '/', '%', '<', '>', '=', '!', '~', '&', '|', '^', '?', ':', ';', ',', '.', '(', ')',
  '[', ']', '{', '}',
];

/// Values for `limits.h` and `stdbool.h` names.
const _builtinMacros = {
  'INT_MAX': '2147483647',
  'INT_MIN': '(-2147483647 - 1)',
  'UINT_MAX': '4294967295u',
  'CHAR_MAX': '127',
  'CHAR_MIN': '(-128)',
  'LONG_MAX': '9223372036854775807L',
  'true': '1',
  'false': '0',
  'NULL': '((void *)0)',
  'EOF': '(-1)',
  'RAND_MAX': '2147483647',
};

List<Token> lex(String src) {
  final out = <Token>[];
  final macros = <String, List<Token>>{};
  for (final e in _builtinMacros.entries) {
    macros[e.key] = _lexPlain(e.value, 0);
  }
  final lines = src.replaceAll('\r', '').split('\n');
  final body = StringBuffer();
  for (var i = 0; i < lines.length; i++) {
    final l = lines[i];
    final t = l.trimLeft();
    if (t.startsWith('#')) {
      final d = t.substring(1).trim();
      if (d.startsWith('include')) {
        final m = RegExp(r'^include\s*<([^>]+)>').firstMatch(d);
        if (m == null || !_headers.contains(m.group(1))) {
          throw TraceUnsupported('#${d.split(RegExp(r'\s*//')).first}', i + 1);
        }
      } else if (d.startsWith('define')) {
        final m = RegExp(r'^define\s+([A-Za-z_]\w*)(\(?)\s*(.*)$').firstMatch(d);
        if (m == null || m.group(2) == '(') throw TraceUnsupported('#define F(x)', i + 1);
        macros[m.group(1)!] = _lexPlain(m.group(3)!.replaceAll(RegExp(r'//.*$'), ''), i + 1);
      } else {
        throw TraceUnsupported('#${d.split(' ').first}', i + 1);
      }
      body.writeln(); // keep line numbers
    } else {
      body.writeln(l);
    }
  }
  for (final t in _lexPlain(body.toString(), 1)) {
    final m = t.kind == Tok.ident ? macros[t.text] : null;
    if (m != null) {
      out.addAll(_expand(m, macros, t.line, {t.text}));
    } else {
      out.add(t);
    }
  }
  out.add(Token(Tok.eof, '', lines.length));
  return out;
}

List<Token> _expand(List<Token> toks, Map<String, List<Token>> macros, int line, Set<String> active) {
  final r = <Token>[];
  for (final t in toks) {
    final m = t.kind == Tok.ident && !active.contains(t.text) ? macros[t.text] : null;
    if (m != null) {
      r.addAll(_expand(m, macros, line, {...active, t.text}));
    } else {
      r.add(Token(t.kind, t.text, line, value: t.value, suffix: t.suffix));
    }
  }
  return r;
}

List<Token> _lexPlain(String s, int firstLine) {
  final out = <Token>[];
  var line = firstLine;
  var i = 0;
  bool isIdStart(int c) => (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || c == 95;
  bool isDigit(int c) => c >= 48 && c <= 57;
  while (i < s.length) {
    final c = s.codeUnitAt(i);
    if (c == 10) {
      line++;
      i++;
      continue;
    }
    if (c == 32 || c == 9 || c == 13 || c == 12 || c == 11) {
      i++;
      continue;
    }
    if (s.startsWith('//', i)) {
      while (i < s.length && s.codeUnitAt(i) != 10) {
        i++;
      }
      continue;
    }
    if (s.startsWith('/*', i)) {
      final end = s.indexOf('*/', i + 2);
      if (end < 0) throw TraceUnsupported.syntax('a comment that never ends', line);
      line += '\n'.allMatches(s.substring(i, end)).length;
      i = end + 2;
      continue;
    }
    if (isIdStart(c)) {
      var j = i;
      while (j < s.length && (isIdStart(s.codeUnitAt(j)) || isDigit(s.codeUnitAt(j)))) {
        j++;
      }
      final w = s.substring(i, j);
      out.add(Token(_keywords.contains(w) ? Tok.keyword : Tok.ident, w, line));
      i = j;
      continue;
    }
    if (isDigit(c) || (c == 46 && i + 1 < s.length && isDigit(s.codeUnitAt(i + 1)))) {
      final m = RegExp(r'0[xX][0-9a-fA-F]+|(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?').matchAsPrefix(s, i)!;
      var text = m.group(0)!;
      var j = i + text.length;
      final sm = RegExp(r'[uUlLfF]*').matchAsPrefix(s, j)!;
      final suffix = sm.group(0)!.toLowerCase();
      j += suffix.length;
      final isFloat = !text.startsWith(RegExp('0[xX]')) && (text.contains('.') || text.contains(RegExp('[eE]')) || suffix.contains('f'));
      if (isFloat) {
        out.add(Token(Tok.floatLit, s.substring(i, j), line, value: double.parse(text), suffix: suffix));
      } else {
        int v;
        if (text.startsWith(RegExp('0[xX]'))) {
          v = int.parse(text.substring(2), radix: 16);
        } else if (text.length > 1 && text.startsWith('0')) {
          v = int.parse(text, radix: 8);
        } else {
          v = int.parse(text);
        }
        out.add(Token(Tok.intLit, s.substring(i, j), line, value: v, suffix: suffix));
      }
      i = j;
      continue;
    }
    if (c == 39) {
      // 'c'
      final (chars, end) = _readQuoted(s, i + 1, 39, line);
      if (chars.length != 1) throw TraceUnsupported.syntax('character constants with more than one character', line);
      out.add(Token(Tok.charLit, s.substring(i, end), line, value: chars[0]));
      i = end;
      continue;
    }
    if (c == 34) {
      final (chars, end) = _readQuoted(s, i + 1, 34, line);
      out.add(Token(Tok.string, s.substring(i, end), line, value: chars));
      i = end;
      continue;
    }
    final p = _puncts.firstWhere((p) => s.startsWith(p, i), orElse: () => '');
    if (p.isEmpty) throw TraceUnsupported.syntax('the character "${s[i]}"', line);
    out.add(Token(Tok.punct, p, line));
    i += p.length;
  }
  return out;
}

/// Reads up to the closing quote; returns the byte values and the index after it.
(List<int>, int) _readQuoted(String s, int i, int quote, int line) {
  final r = <int>[];
  while (true) {
    if (i >= s.length || s.codeUnitAt(i) == 10) throw TraceUnsupported.syntax('a quote that never ends', line);
    final c = s.codeUnitAt(i);
    if (c == quote) return (r, i + 1);
    if (c == 92) {
      final e = s[i + 1];
      i += 2;
      switch (e) {
        case 'n':
          r.add(10);
        case 't':
          r.add(9);
        case 'r':
          r.add(13);
        case '0':
          r.add(0);
        case '\\':
          r.add(92);
        case "'":
          r.add(39);
        case '"':
          r.add(34);
        case 'a':
          r.add(7);
        case 'b':
          r.add(8);
        case 'f':
          r.add(12);
        case 'v':
          r.add(11);
        case '?':
          r.add(63);
        default:
          throw TraceUnsupported('the escape \\$e', line);
      }
      continue;
    }
    // Non-ASCII text: UTF-8 bytes, as gcc stores them.
    if (c < 128) {
      r.add(c);
      i++;
    } else {
      final cp = _codePointAt(s, i);
      r.addAll(_utf8(cp));
      i += cp > 0xFFFF ? 2 : 1;
    }
  }
}

int _codePointAt(String s, int i) {
  final hi = s.codeUnitAt(i);
  if (hi >= 0xD800 && hi <= 0xDBFF && i + 1 < s.length) {
    final lo = s.codeUnitAt(i + 1);
    return 0x10000 + ((hi - 0xD800) << 10) + (lo - 0xDC00);
  }
  return hi;
}

List<int> _utf8(int cp) {
  if (cp < 0x80) return [cp];
  if (cp < 0x800) return [0xC0 | (cp >> 6), 0x80 | (cp & 0x3F)];
  if (cp < 0x10000) return [0xE0 | (cp >> 12), 0x80 | ((cp >> 6) & 0x3F), 0x80 | (cp & 0x3F)];
  return [0xF0 | (cp >> 18), 0x80 | ((cp >> 12) & 0x3F), 0x80 | ((cp >> 6) & 0x3F), 0x80 | (cp & 0x3F)];
}
