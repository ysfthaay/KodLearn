// Trace your own code (Phase 6): C types with gcc's sizes on a 64-bit
// machine (the server's gcc), so `sizeof` and the memory boxes agree with
// what the lessons teach.

enum Kind { void_, integer, floating, pointer, array, struct_ }

class StructDef {
  final String tag;
  final List<(String, CType)> fields = [];
  bool complete = false;
  StructDef(this.tag);

  int get size {
    var off = 0;
    for (final (_, t) in fields) {
      off = _alignUp(off, t.align) + t.size;
    }
    return _alignUp(off, align);
  }

  int get align => fields.fold(1, (a, f) => f.$2.align > a ? f.$2.align : a);

  CType? fieldType(String name) {
    for (final (n, t) in fields) {
      if (n == name) return t;
    }
    return null;
  }

  /// The first slot of [name] among the struct's flattened scalars.
  int slotOf(String name) {
    var s = 0;
    for (final (n, t) in fields) {
      if (n == name) return s;
      s += t.slots;
    }
    return -1;
  }
}

int _alignUp(int n, int a) => (n + a - 1) ~/ a * a;
int alignUp(int n, int a) => _alignUp(n, a);

class CType {
  final Kind kind;

  /// Integers: char, short, int, long, _Bool; floating: float, double.
  final String base;
  final bool unsigned;
  final CType? of;
  final int count;
  final StructDef? struct;
  const CType._(this.kind, {this.base = '', this.unsigned = false, this.of, this.count = 0, this.struct});

  static const void_ = CType._(Kind.void_, base: 'void');
  static const char = CType._(Kind.integer, base: 'char');
  static const uchar = CType._(Kind.integer, base: 'char', unsigned: true);
  static const short = CType._(Kind.integer, base: 'short');
  static const int_ = CType._(Kind.integer, base: 'int');
  static const uint = CType._(Kind.integer, base: 'int', unsigned: true);
  static const long = CType._(Kind.integer, base: 'long');
  static const ulong = CType._(Kind.integer, base: 'long', unsigned: true);
  static const bool_ = CType._(Kind.integer, base: '_Bool', unsigned: true);
  static const float = CType._(Kind.floating, base: 'float');
  static const double_ = CType._(Kind.floating, base: 'double');

  static CType integer(String base, bool unsigned) => CType._(Kind.integer, base: base, unsigned: unsigned);
  static CType pointer(CType to) => CType._(Kind.pointer, of: to);
  static CType array(CType of, int count) => CType._(Kind.array, of: of, count: count);
  static CType structOf(StructDef d) => CType._(Kind.struct_, struct: d);

  bool get isInteger => kind == Kind.integer;
  bool get isFloat => kind == Kind.floating;
  bool get isArith => isInteger || isFloat;
  bool get isPointer => kind == Kind.pointer;
  bool get isArray => kind == Kind.array;
  bool get isStruct => kind == Kind.struct_;
  bool get isScalar => isArith || isPointer;
  bool get isVoid => kind == Kind.void_;
  bool get isChar => isInteger && base == 'char';

  int get size => switch (kind) {
        Kind.void_ => 1,
        Kind.integer => const {'char': 1, '_Bool': 1, 'short': 2, 'int': 4, 'long': 8}[base]!,
        Kind.floating => base == 'float' ? 4 : 8,
        Kind.pointer => 8,
        Kind.array => of!.size * count,
        Kind.struct_ => struct!.size,
      };

  int get align => switch (kind) {
        Kind.array => of!.align,
        Kind.struct_ => struct!.align,
        _ => size,
      };

  /// How many scalar slots a value of this type takes in the tracer's memory.
  int get slots => switch (kind) {
        Kind.array => of!.slots * count,
        Kind.struct_ => struct!.fields.fold(0, (a, f) => a + f.$2.slots),
        _ => 1,
      };

  bool same(CType o) {
    if (kind != o.kind) return false;
    return switch (kind) {
      Kind.integer || Kind.floating => base == o.base && unsigned == o.unsigned,
      Kind.pointer => of!.same(o.of!) || of!.isVoid || o.of!.isVoid,
      Kind.array => count == o.count && of!.same(o.of!),
      Kind.struct_ => identical(struct, o.struct),
      Kind.void_ => true,
    };
  }

  /// As C writes it: `int`, `char *`, `int[3]`, `struct nokta`.
  String get name => switch (kind) {
        Kind.void_ => 'void',
        Kind.integer => base == 'char' && unsigned
            ? 'unsigned char'
            : unsigned && base != '_Bool'
                ? 'unsigned ${base == 'int' ? 'int' : base}'
                : base,
        Kind.floating => base,
        Kind.pointer => '${of!.name} *'.replaceAll('* *', '**'),
        Kind.array => _arrayName(),
        Kind.struct_ => 'struct ${struct!.tag}',
      };

  String _arrayName() {
    var t = this;
    final dims = StringBuffer();
    while (t.isArray) {
      dims.write('[${t.count}]');
      t = t.of!;
    }
    return '${t.name}$dims';
  }

  @override
  String toString() => name;
}
