import 'dart:typed_data';

/// One printf conversion (`%-8.2f`), parsed.
class CFormatSpec {
  final bool left, zero, plus, space;
  final int? width, precision;

  /// d i u x X o c s f e E %
  final String conversion;

  const CFormatSpec({
    this.left = false,
    this.zero = false,
    this.plus = false,
    this.space = false,
    this.width,
    this.precision,
    required this.conversion,
  });

  static final _spec = RegExp(r'^%([-+ 0]*)(\d+)?(?:\.(\d+))?([diuxXocsfeE%])$');

  /// Null when [text] isn't exactly one conversion.
  static CFormatSpec? parse(String text) {
    final m = _spec.firstMatch(text);
    if (m == null) return null;
    final flags = m.group(1)!;
    return CFormatSpec(
      left: flags.contains('-'),
      zero: flags.contains('0'),
      plus: flags.contains('+'),
      space: flags.contains(' '),
      width: m.group(2) == null ? null : int.parse(m.group(2)!),
      precision: m.group(3) == null ? null : int.parse(m.group(3)!),
      conversion: m.group(4)!,
    );
  }

  /// What kind of value the conversion prints.
  CValueKind get kind => switch (conversion) {
    'f' || 'e' || 'E' => CValueKind.real,
    's' => CValueKind.text,
    'c' => CValueKind.char,
    '%' => CValueKind.none,
    _ => CValueKind.integer,
  };
}

enum CValueKind { integer, real, text, char, none }

/// printf with one conversion, like C on a 64-bit machine with 32-bit ints:
/// [value] is an int (d i u x X o, or a char code for c), a double (f e E),
/// or a String (s, or the first character for c). Exact halves round to even,
/// as glibc and macOS do (`%.0f` of 2.5 is "2").
String cFormat(CFormatSpec spec, Object? value) {
  final numeric = spec.kind == CValueKind.integer || spec.kind == CValueKind.real;
  String sign = '';
  String body;
  switch (spec.conversion) {
    case '%':
      return '%';
    case 's':
      final s = '$value';
      body = spec.precision != null && spec.precision! < s.length ? s.substring(0, spec.precision) : s;
    case 'c':
      body = value is int ? String.fromCharCode(value & 0xFF) : ('$value'.isEmpty ? '' : '$value'[0]);
    case 'd' || 'i':
      final v = (value as num).toInt().toSigned(32);
      sign = v < 0 ? '-' : (spec.plus ? '+' : (spec.space ? ' ' : ''));
      body = _minDigits(v.abs().toString(), spec.precision);
    case 'u' || 'x' || 'X' || 'o':
      final v = (value as num).toInt().toUnsigned(32);
      body = switch (spec.conversion) {
        'x' => v.toRadixString(16),
        'X' => v.toRadixString(16).toUpperCase(),
        'o' => v.toRadixString(8),
        _ => v.toString(),
      };
      body = _minDigits(body, spec.precision);
    default: // f e E
      final v = (value as num).toDouble();
      final negative = v < 0 || (v == 0 && v.isNegative);
      sign = negative ? '-' : (spec.plus ? '+' : (spec.space ? ' ' : ''));
      final p = spec.precision ?? 6;
      body = spec.conversion == 'f' ? _fixed(v.abs(), p) : _exponent(v.abs(), p, upper: spec.conversion == 'E');
  }
  final width = spec.width ?? 0;
  final length = sign.length + body.length;
  if (length >= width) return sign + body;
  final pad = width - length;
  if (spec.left) return sign + body + ' ' * pad;
  // Zeros go after the sign; with an integer precision the 0 flag is ignored.
  if (spec.zero && numeric && !(spec.kind == CValueKind.integer && spec.precision != null)) return sign + '0' * pad + body;
  return ' ' * pad + sign + body;
}

String _minDigits(String digits, int? precision) {
  if (precision == null) return digits;
  if (precision == 0 && digits == '0') return '';
  return digits.padLeft(precision, '0');
}

/// |v| exactly, as digits / 10^scale (every double is a finite decimal).
(BigInt, int) _exact(double v) {
  final bytes = ByteData(8)..setFloat64(0, v);
  final hi = bytes.getUint32(0), lo = bytes.getUint32(4);
  final exponent = (hi >> 20) & 0x7FF;
  var mantissa = (BigInt.from(hi & 0xFFFFF) << 32) | BigInt.from(lo);
  int e;
  if (exponent == 0) {
    e = -1074;
  } else {
    mantissa |= BigInt.one << 52;
    e = exponent - 1075;
  }
  if (e >= 0) return (mantissa << e, 0);
  return (mantissa * BigInt.from(5).pow(-e), -e);
}

/// Drops [drop] decimal digits from [digits], rounding half to even.
BigInt _round(BigInt digits, int drop) {
  if (drop <= 0) return digits * BigInt.from(10).pow(-drop);
  final divisor = BigInt.from(10).pow(drop);
  var q = digits ~/ divisor;
  final r = digits.remainder(divisor) * BigInt.two;
  if (r > divisor || (r == divisor && q.isOdd)) q += BigInt.one;
  return q;
}

String _fixed(double v, int precision) {
  final (digits, scale) = _exact(v);
  final q = _round(digits, scale - precision).toString().padLeft(precision + 1, '0');
  if (precision == 0) return q;
  return '${q.substring(0, q.length - precision)}.${q.substring(q.length - precision)}';
}

String _exponent(double v, int precision, {bool upper = false}) {
  String e(int x) => '${upper ? 'E' : 'e'}${x < 0 ? '-' : '+'}${x.abs().toString().padLeft(2, '0')}';
  if (v == 0) return '0${precision > 0 ? '.${'0' * precision}' : ''}${e(0)}';
  final (digits, scale) = _exact(v);
  final n = digits.toString().length;
  var exp10 = n - 1 - scale;
  var q = _round(digits, n - (precision + 1));
  if (q.toString().length > precision + 1) {
    // 9.99… rounded up to 10.0…
    q = q ~/ BigInt.from(10);
    exp10++;
  }
  final s = q.toString();
  return '${s[0]}${precision > 0 ? '.${s.substring(1)}' : ''}${e(exp10)}';
}
