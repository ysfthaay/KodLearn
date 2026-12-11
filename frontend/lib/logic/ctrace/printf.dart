// Trace your own code (Phase 6): printf's formatting, digit for digit like
// glibc. Decimals are rounded on the number's exact value (round half to
// even), so `%.2f` of 0.125 prints 0.12 as gcc's program does.

import 'interp.dart';

/// Formats [fmt] (bytes) with [args]; [str] reads a `%s` argument and
/// [ptr] writes a `%p` one.
List<int> formatC(List<int> fmt, List<Value> args, List<int> Function(Value) str, int line, String Function(Value) ptr) {
  final out = <int>[];
  var ai = 0;
  Value nextArg(String conv) {
    if (ai >= args.length) throw TraceRuntimeError('printf has more % than values (%$conv)', line);
    return args[ai++];
  }

  for (var i = 0; i < fmt.length; i++) {
    final c = fmt[i];
    if (c != 37) {
      out.add(c);
      continue;
    }
    i++;
    if (i >= fmt.length) break;
    var left = false, plus = false, space = false, alt = false, zero = false;
    for (; i < fmt.length; i++) {
      final f = String.fromCharCode(fmt[i]);
      if (f == '-') {
        left = true;
      } else if (f == '+') {
        plus = true;
      } else if (f == ' ') {
        space = true;
      } else if (f == '#') {
        alt = true;
      } else if (f == '0') {
        zero = true;
      } else {
        break;
      }
    }
    var width = 0;
    if (i < fmt.length && fmt[i] == 42) {
      width = _int(nextArg('*'), line);
      if (width < 0) {
        left = true;
        width = -width;
      }
      i++;
    } else {
      while (i < fmt.length && fmt[i] >= 48 && fmt[i] <= 57) {
        width = width * 10 + fmt[i] - 48;
        i++;
      }
    }
    int? prec;
    if (i < fmt.length && fmt[i] == 46) {
      i++;
      prec = 0;
      if (i < fmt.length && fmt[i] == 42) {
        prec = _int(nextArg('*'), line);
        if (prec < 0) prec = null;
        i++;
      } else {
        while (i < fmt.length && fmt[i] >= 48 && fmt[i] <= 57) {
          prec = prec! * 10 + fmt[i] - 48;
          i++;
        }
      }
    }
    var len = '';
    while (i < fmt.length && 'hlLzjt'.codeUnits.contains(fmt[i])) {
      len += String.fromCharCode(fmt[i]);
      i++;
    }
    if (i >= fmt.length) break;
    final conv = String.fromCharCode(fmt[i]);
    String sign = '', body;
    var numeric = true;
    switch (conv) {
      case '%':
        out.add(37);
        continue;
      case 'd' || 'i':
        final v = _int(nextArg(conv), line, conv);
        final x = len.contains('l') || len == 'z' || len == 'j' || len == 't' ? v : len == 'hh' ? v.toSigned(8) : len == 'h' ? v.toSigned(16) : v.toSigned(32);
        if (x < 0) {
          sign = '-';
        } else if (plus) {
          sign = '+';
        } else if (space) {
          sign = ' ';
        }
        body = _digits(x.abs().toString(), prec);
      case 'u' || 'x' || 'X' || 'o':
        final v = _int(nextArg(conv), line, conv);
        final bits = len.contains('l') || len == 'z' || len == 'j' || len == 't' ? 64 : len == 'hh' ? 8 : len == 'h' ? 16 : 32;
        final big = bits == 64 ? BigInt.from(v).toUnsigned(64) : BigInt.from(v.toUnsigned(bits));
        var s = big.toRadixString(conv == 'o' ? 8 : conv == 'u' ? 10 : 16);
        if (conv == 'X') s = s.toUpperCase();
        body = _digits(s, prec);
        if (alt && conv == 'o' && !body.startsWith('0')) body = '0$body';
        if (alt && (conv == 'x' || conv == 'X') && big != BigInt.zero) sign = conv == 'x' ? '0x' : '0X';
      case 'c':
        final v = _int(nextArg(conv), line, conv);
        numeric = false;
        final pad = width > 1 ? width - 1 : 0;
        if (!left) out.addAll(List.filled(pad, 32));
        out.add(v & 0xFF);
        if (left) out.addAll(List.filled(pad, 32));
        continue;
      case 's':
        final v = nextArg(conv);
        if (v is PtrV && v.obj == null) {
          body = '(null)';
          final bytes = (prec != null && prec < 6) ? <int>[] : body.codeUnits;
          _pad(out, bytes, width, left);
          continue;
        }
        if (v is! PtrV) throw TraceRuntimeError('printf %s needs text (a char array or pointer)', line);
        var bytes = str(v);
        if (prec != null && bytes.length > prec) bytes = bytes.sublist(0, prec);
        _pad(out, bytes, width, left);
        continue;
      case 'p':
        _pad(out, ptr(nextArg(conv)).codeUnits, width, left);
        continue;
      case 'f' || 'F' || 'e' || 'E' || 'g' || 'G':
        final v = nextArg(conv);
        if (v is! FltV) throw TraceRuntimeError('printf %$conv needs a decimal number (double), not ${v.type.name}', line);
        final x = v.v;
        if (x.isNegative) {
          sign = '-';
        } else if (plus) {
          sign = '+';
        } else if (space) {
          sign = ' ';
        }
        final upper = conv == 'F' || conv == 'E' || conv == 'G';
        if (x.isNaN || x.isInfinite) {
          body = x.isNaN ? 'nan' : 'inf';
          if (upper) body = body.toUpperCase();
          if (x.isNaN) sign = sign == '-' ? '-' : sign;
          zero = false;
        } else {
          body = switch (conv.toLowerCase()) {
            'f' => fixed(x.abs(), prec ?? 6, alt),
            'e' => expo(x.abs(), prec ?? 6, alt),
            _ => general(x.abs(), prec ?? 6, alt),
          };
          if (upper) body = body.toUpperCase();
        }
      default:
        throw TraceUnsupported('printf %$conv', line);
    }
    // Pad: zeros go between the sign and the digits.
    final total = sign.length + body.length;
    if (total >= width) {
      out.addAll('$sign$body'.codeUnits);
    } else if (left) {
      out.addAll('$sign$body${' ' * (width - total)}'.codeUnits);
    } else if (zero && numeric && (prec == null || 'fFeEgG'.contains(conv))) {
      out.addAll('$sign${'0' * (width - total)}$body'.codeUnits);
    } else {
      out.addAll('${' ' * (width - total)}$sign$body'.codeUnits);
    }
  }
  return out;
}

void _pad(List<int> out, List<int> bytes, int width, bool left) {
  final pad = width > bytes.length ? width - bytes.length : 0;
  if (!left) out.addAll(List.filled(pad, 32));
  out.addAll(bytes);
  if (left) out.addAll(List.filled(pad, 32));
}

int _int(Value v, int line, [String conv = '*']) {
  if (v is IntV) return v.v;
  if (v is PtrV) throw TraceRuntimeError('printf %$conv needs a whole number, not a pointer', line);
  throw TraceRuntimeError('printf %$conv needs a whole number, not ${v.type.name}', line);
}

String _digits(String s, int? prec) {
  if (prec == null) return s;
  if (prec == 0 && s == '0') return '';
  return s.padLeft(prec, '0');
}

// ── Exact decimals ──

/// [x] (finite, ≥ 0) as digits / 10^scale, exactly.
(BigInt, int) exact(double x) {
  if (x == 0) return (BigInt.zero, 0);
  // x = mantissa * 2^exp with an integer mantissa.
  var m = x;
  var e = 0;
  while (m != m.truncateToDouble()) {
    m *= 2;
    e--;
  }
  final mant = BigInt.from(m);
  if (e == 0) return (mant, 0);
  // m / 2^k = m * 5^k / 10^k
  final k = -e;
  return (mant * BigInt.from(5).pow(k), k);
}

BigInt _round(BigInt d, int scale, int newScale) {
  if (newScale >= scale) return d * BigInt.from(10).pow(newScale - scale);
  final div = BigInt.from(10).pow(scale - newScale);
  final q = d ~/ div, r = d.remainder(div);
  final twice = r * BigInt.two;
  if (twice > div || (twice == div && q.isOdd)) return q + BigInt.one;
  return q;
}

String fixed(double x, int prec, bool alt) {
  final (d, s) = exact(x);
  final q = _round(d, s, prec).toString().padLeft(prec + 1, '0');
  if (prec == 0) return alt ? '$q.' : q;
  return '${q.substring(0, q.length - prec)}.${q.substring(q.length - prec)}';
}

/// The digits and decimal exponent of [x] rounded to [sig] significant digits.
(String, int) _sig(double x, int sig) {
  if (x == 0) return ('0' * sig, 0);
  final (d, s) = exact(x);
  var exp10 = d.toString().length - 1 - s;
  var q = _round(d, s, sig - 1 - exp10);
  if (q.toString().length > sig) {
    exp10++;
    q = q ~/ BigInt.from(10);
  }
  return (q.toString(), exp10);
}

String _expPart(int e) => 'e${e < 0 ? '-' : '+'}${e.abs().toString().padLeft(2, '0')}';

String expo(double x, int prec, bool alt) {
  final (digits, e) = _sig(x, prec + 1);
  final mant = prec == 0 ? (alt ? '${digits[0]}.' : digits[0]) : '${digits[0]}.${digits.substring(1)}';
  return '$mant${_expPart(e)}';
}

String general(double x, int prec, bool alt) {
  final p = prec == 0 ? 1 : prec;
  final (_, e) = _sig(x, p);
  String r;
  if (p > e && e >= -4) {
    r = fixed(x, p - 1 - e, alt);
  } else {
    r = expo(x, p - 1, alt);
  }
  if (alt) return r;
  // Drop trailing zeros (and a lone point) from the decimal part.
  final ePos = r.indexOf('e');
  var mant = ePos < 0 ? r : r.substring(0, ePos);
  final tail = ePos < 0 ? '' : r.substring(ePos);
  if (mant.contains('.')) {
    mant = mant.replaceFirst(RegExp(r'0+$'), '');
    if (mant.endsWith('.')) mant = mant.substring(0, mant.length - 1);
  }
  return '$mant$tail';
}
