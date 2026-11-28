/// How a compiler lays a struct out on a 64-bit machine (docs/lessons-plan.md,
/// Phase 8): each field starts at a multiple of its alignment, and the whole
/// struct is padded to a multiple of its largest alignment. Same rule as
/// content/playgrounds.mjs, which a backend test checks against real gcc.
class PlacedField {
  final String type, name;
  final int offset, size;
  const PlacedField(this.type, this.name, this.offset, this.size);
}

class StructLayout {
  final List<PlacedField> fields;
  final int size;
  const StructLayout(this.fields, this.size);

  int get padding => size - fields.fold(0, (sum, f) => sum + f.size);

  /// The field that owns each byte, or null for padding.
  List<PlacedField?> get bytes => [for (var b = 0; b < size; b++) fields.where((f) => b >= f.offset && b < f.offset + f.size).firstOrNull];

  static const _scalars = {'char': 1, 'short': 2, 'int': 4, 'float': 4, 'long': 8, 'double': 8};

  /// (size, alignment), or null for a type this doesn't know.
  static (int, int)? typeInfo(String type) {
    final t = type.trim();
    if (t.endsWith('*')) return (8, 8);
    final arr = RegExp(r'^(.+?)\s*\[(\d+)\]$').firstMatch(t);
    if (arr != null) {
      final inner = typeInfo(arr.group(1)!);
      return inner == null ? null : (inner.$1 * int.parse(arr.group(2)!), inner.$2);
    }
    final size = _scalars[t];
    return size == null ? null : (size, size);
  }

  static StructLayout of(List<(String, String)> fields) {
    var offset = 0, align = 1;
    final placed = <PlacedField>[];
    for (final (type, name) in fields) {
      final (size, a) = typeInfo(type)!;
      offset = (offset + a - 1) ~/ a * a;
      placed.add(PlacedField(type, name, offset, size));
      offset += size;
      if (a > align) align = a;
    }
    return StructLayout(placed, (offset + align - 1) ~/ align * align);
  }

  /// The declaration as C: `char ad[10];` for arrays.
  static String declaration(String type, String name) {
    final arr = RegExp(r'^(.+?)\s*\[(\d+)\]$').firstMatch(type.trim());
    return arr == null ? '$type $name;' : '${arr.group(1)} $name[${arr.group(2)}];';
  }

  /// A program that prints each field's offset and then the size.
  static String program(String name, List<(String, String)> fields) => [
    '#include <stdio.h>',
    '#include <stddef.h>',
    '',
    'struct $name {',
    for (final (type, field) in fields) '    ${declaration(type, field)}',
    '};',
    '',
    'int main() {',
    for (final (_, field) in fields) '    printf("%zu\\n", offsetof(struct $name, $field));',
    '    printf("%zu\\n", sizeof(struct $name));',
    '    return 0;',
    '}',
  ].join('\n');
}
