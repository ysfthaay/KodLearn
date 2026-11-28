import 'package:flutter/material.dart';

import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';

const _dangling = Color(0xFFF59E0B);
const _monoFamily = 'monospace';

/// What a pointer points at, found in the step.
typedef _Target = ({String id, MemBox box, int? index, String? field});

/// Memory boxes (docs/lessons-plan.md, Phase 7), shown by a trace step:
/// variables as labelled boxes with short addresses, arrays as numbered
/// cells, strings as cells ending in `\0`, structs as grouped fields, and
/// pointers as arrows to what they point at. Every pointer also says it in
/// words ("→ x"), which is all Sakin Mod shows, and screen readers hear
/// "p points to x". `malloc` blocks sit apart, in the heap.
class LessonMemory extends StatefulWidget {
  /// The step being shown; null before the first one.
  final TraceStep? step;
  final TraceStep? prev;

  /// The first step marks everything it shows as new.
  final bool isFirst;

  /// Label the stack and heap; true when the trace uses the heap at all.
  final bool showAreas;

  const LessonMemory({super.key, required this.step, this.prev, this.isFirst = false, this.showAreas = false});

  @override
  State<LessonMemory> createState() => _LessonMemoryState();
}

class _LessonMemoryState extends State<LessonMemory> {
  final _paintKey = GlobalKey();
  final Map<String, GlobalKey> _keys = {};

  /// Pointers to draw, found while building: (from id, to id, dangling).
  final List<(String, String, bool)> _links = [];

  /// Where those pointers are on screen, measured after layout.
  List<(Offset, Offset, bool)> _arrows = const [];

  GlobalKey _key(String id) => _keys.putIfAbsent(id, GlobalKey.new);

  static String _boxId(int? frame, String name) => frame == null ? 'h/$name' : 'f$frame/$name';

  /// The frame the pointer is in first, then the other frames from the
  /// innermost out, then the heap; `fn:name` picks a frame. Same order as
  /// the content generator's check (content/memory.mjs).
  static _Target? _resolve(TraceStep step, String target, int? ownFrame) {
    if (target == 'NULL') return null;
    final m = RegExp(r'^(?:([A-Za-z_]\w*):)?([A-Za-z_#][\w#]*)(?:\[(\d+)\]|\.([A-Za-z_]\w*))?$').firstMatch(target);
    if (m == null) return null;
    final fn = m.group(1), name = m.group(2)!, index = m.group(3), field = m.group(4);
    final order = <int?>[];
    final frames = step.frames;
    if (fn != null) {
      for (var f = frames.length - 1; f >= 0; f--) {
        if (frames[f].fn == fn) order.add(f);
      }
    } else {
      if (ownFrame != null) order.add(ownFrame);
      for (var f = frames.length - 1; f >= 0; f--) {
        if (f != ownFrame) order.add(f);
      }
      order.add(null);
    }
    for (final f in order) {
      final boxes = f == null ? step.heap : frames[f].boxes;
      final box = boxes.where((b) => b.name == name).firstOrNull;
      if (box == null) continue;
      return (id: _boxId(f, name), box: box, index: index == null ? null : int.parse(index), field: field);
    }
    return null;
  }

  /// A cell's address: the box's, plus its index times the element size.
  static String _addrOf(MemBox box, int? index) {
    if (index == null) return box.addr;
    final base = int.tryParse(box.addr.substring(2), radix: 16);
    if (base == null) return box.addr;
    final size = box.size ?? (box.chars != null ? 1 : 4);
    return '0x${(base + index * size).toRadixString(16)}';
  }

  /// The previous step's box in the same place, to see what changed.
  MemBox? _before(int? frame, String name) {
    final prev = widget.prev;
    if (prev == null) return null;
    if (frame == null) return prev.heap.where((b) => b.name == name).firstOrNull;
    final now = widget.step!.frames[frame];
    if (frame >= prev.frames.length || prev.frames[frame].fn != now.fn) return null;
    return prev.frames[frame].boxes.where((b) => b.name == name).firstOrNull;
  }

  void _measure() {
    if (!mounted) return;
    final origin = _paintKey.currentContext?.findRenderObject() as RenderBox?;
    if (origin == null || !origin.hasSize) return;
    Rect? rectOf(String id) {
      final r = _keys[id]?.currentContext?.findRenderObject() as RenderBox?;
      if (r == null || !r.hasSize || !r.attached) return null;
      return origin.globalToLocal(r.localToGlobal(Offset.zero)) & r.size;
    }

    final arrows = <(Offset, Offset, bool)>[];
    for (final (from, to, dangling) in _links) {
      final a = rectOf(from), b = rectOf(to);
      if (a == null || b == null) continue;
      if (b.top > a.bottom + 4) {
        arrows.add((a.bottomCenter, b.topCenter, dangling));
      } else if (b.bottom < a.top - 4) {
        arrows.add((a.topCenter, b.bottomCenter, dangling));
      } else {
        arrows.add((a.topCenter, b.topCenter, dangling));
      }
    }
    if (!_sameArrows(arrows, _arrows)) setState(() => _arrows = arrows);
  }

  static bool _sameArrows(List<(Offset, Offset, bool)> a, List<(Offset, Offset, bool)> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final step = widget.step;
    final calm = PreferencesScope.of(context).calmVisuals;
    _links.clear();

    final frames = step?.frames.indexed.where((e) => e.$2.boxes.isNotEmpty).toList() ?? const [];
    final heap = step?.heap ?? const <MemBox>[];
    final empty = frames.isEmpty && heap.isEmpty;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.memTitle.toUpperCase(),
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1, color: kod.inkMuted),
        ),
        const SizedBox(height: 6),
        if (empty)
          Text(l.memEmpty, style: TextStyle(fontSize: 13, color: kod.inkMuted))
        else ...[
          if (widget.showAreas) _areaLabel(l.memStack),
          for (final (f, frame) in frames) ...[
            if (step!.frames.length > 1)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${frame.fn}()',
                  style: TextStyle(fontFamily: _monoFamily, fontSize: 12, fontWeight: FontWeight.w700, color: kod.accent),
                ),
              ),
            _area(context, step, f, frame.boxes),
          ],
          if (heap.isNotEmpty || widget.showAreas) ...[
            const SizedBox(height: 6),
            _areaLabel(l.memHeap),
            if (heap.isEmpty) Text('—', style: TextStyle(color: kod.inkMuted)) else _area(context, step!, null, heap),
          ],
          const SizedBox(height: 6),
          Text(l.memShortAddresses, style: TextStyle(fontSize: 11, color: kod.inkMuted)),
        ],
      ],
    );

    if (!calm) WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kod.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kod.ink.withValues(alpha: 0.1)),
      ),
      child: CustomPaint(
        key: _paintKey,
        // Behind the boxes: cells hide the lines and labels stay on top.
        painter: calm ? null : MemoryArrowPainter(_arrows, kod.accent, _dangling),
        child: content,
      ),
    );
  }

  Widget _areaLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 2),
    child: Text(
      text,
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: kod.ink),
    ),
  );

  Widget _area(BuildContext context, TraceStep step, int? frame, List<MemBox> boxes) => Padding(
    // Room above the boxes for arrows that arc over them.
    padding: const EdgeInsets.only(top: 22, bottom: 4),
    child: Wrap(
      spacing: 18,
      runSpacing: 28,
      crossAxisAlignment: WrapCrossAlignment.start,
      children: [for (final box in boxes) _box(context, step, frame, box)],
    ),
  );

  Widget _box(BuildContext context, TraceStep step, int? frame, MemBox box) {
    final l = context.l10n;
    final id = _boxId(frame, box.name);
    final before = _before(frame, box.name);
    final changed = widget.isFirst || (widget.prev != null && (before == null || before.signature != box.signature));

    String? pointsText;
    String label;
    Widget body;
    final shownCells = box.shownCells;
    if (box.points != null) {
      final target = _resolve(step, box.points!, frame);
      final dangling = target != null && target.box.freed;
      if (target != null) {
        // A pointer to a whole array holds its first cell's address, so
        // the arrow lands on [0].
        final to = target.index != null
            ? '${target.id}[${target.index}]'
            : target.field != null
            ? '${target.id}.${target.field}'
            : target.box.shownCells != null
            ? '${target.id}[0]'
            : target.id;
        _links.add(('$id>', to, dangling));
      }
      final shown = target == null
          ? 'NULL'
          : target.field != null
          ? '&${box.points}'
          : _addrOf(target.box, target.index);
      pointsText = target == null ? '→ NULL' : '→ ${box.points}${dangling ? ' (${l.memFreed})' : ''}';
      label = [target == null ? l.memPointsNull(box.name) : l.memPointsTo(box.name, box.points!), if (dangling) l.memDangling].join(', ');
      body = KeyedSubtree(
        key: _key(id),
        child: _cell(shown, changed: changed, key: _key('$id>'), pointer: true, warn: dangling),
      );
    } else if (shownCells != null) {
      final old = before?.shownCells;
      label = '${box.name} = ${box.chars != null ? '"${box.chars}"' : '[${shownCells.join(', ')}]'}';
      body = Row(
        key: _key(id),
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (k, v) in shownCells.indexed)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _cell(
                  v,
                  key: _key('$id[$k]'),
                  changed: widget.isFirst || (widget.prev != null && (old == null || k >= old.length || old[k] != v)),
                  joined: true,
                  muted: box.chars != null && k == shownCells.length - 1,
                ),
                const SizedBox(height: 2),
                Text(
                  '[$k]',
                  style: TextStyle(fontFamily: _monoFamily, fontSize: 10.5, color: kod.inkMuted),
                ),
                Text(
                  _addrOf(box, k),
                  style: TextStyle(fontFamily: _monoFamily, fontSize: 9.5, color: kod.inkMuted.withValues(alpha: 0.8)),
                ),
              ],
            ),
        ],
      );
    } else if (box.fields != null) {
      final old = before?.fields;
      label = '${box.name} = {${box.fields!.entries.map((e) => '${e.key} = ${e.value}').join(', ')}}';
      body = Container(
        key: _key(id),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: kod.ink.withValues(alpha: 0.25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final MapEntry(key: name, value: value) in box.fields!.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 52,
                      child: Text(
                        '.$name',
                        style: TextStyle(fontFamily: _monoFamily, fontSize: 12, color: kod.inkMuted),
                      ),
                    ),
                    _cell(
                      value,
                      key: _key('$id.$name'),
                      changed: widget.isFirst || (widget.prev != null && (old == null || old[name] != value)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    } else {
      label = '${box.name} = ${box.value}';
      body = KeyedSubtree(
        key: _key(id),
        child: _cell(box.value ?? '', changed: changed),
      );
    }

    final typeLine = [
      if (box.type != null) box.type!,
      if (box.size != null) shownCells != null ? '${shownCells.length} × ${l.memBytes(box.size!)}' : l.memBytes(box.size!),
    ].join(' · ');
    final semantics = [
      label,
      if (box.type != null) box.type!,
      l.memAddress(box.addr),
      if (changed) l.traceChanged,
      if (box.freed) l.memFreed,
    ].join(', ');

    return Semantics(
      label: semantics,
      excludeSemantics: true,
      child: Opacity(
        opacity: box.freed ? 0.5 : 1,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            body,
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  box.name,
                  style: TextStyle(fontFamily: _monoFamily, fontSize: 13, fontWeight: FontWeight.w700, color: kod.ink),
                ),
                if (changed && !box.freed) ...[
                  const SizedBox(width: 6),
                  Text(
                    l.traceChanged,
                    style: TextStyle(fontSize: 10.5, color: kod.accent, fontWeight: FontWeight.w700),
                  ),
                ],
              ],
            ),
            if (typeLine.isNotEmpty)
              Text(
                typeLine,
                style: TextStyle(fontFamily: _monoFamily, fontSize: 11, color: kod.inkMuted),
              ),
            Text(
              box.addr,
              style: TextStyle(fontFamily: _monoFamily, fontSize: 11, color: kod.inkMuted),
            ),
            if (pointsText != null)
              Text(
                pointsText,
                style: TextStyle(fontFamily: _monoFamily, fontSize: 12, fontWeight: FontWeight.w700, color: kod.accent),
              ),
            if (box.freed)
              Text(
                l.memFreed,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _dangling),
              ),
          ],
        ),
      ),
    );
  }

  Widget _cell(
    String text, {
    Key? key,
    bool changed = false,
    bool pointer = false,
    bool warn = false,
    bool joined = false,
    bool muted = false,
  }) {
    final border = warn
        ? _dangling
        : changed
        ? kod.accent
        : kod.ink.withValues(alpha: 0.3);
    // IntrinsicWidth: centred text, but only as wide as the value needs.
    return IntrinsicWidth(
      child: Container(
        key: key,
        constraints: const BoxConstraints(minWidth: 44, minHeight: 34),
        margin: EdgeInsets.only(right: joined ? 2 : 0),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          // Opaque, so an arrow passing behind doesn't show through.
          color: Color.alphaBlend(changed ? kod.accent.withValues(alpha: 0.12) : kod.ink.withValues(alpha: 0.04), kod.surface),
          borderRadius: BorderRadius.circular(joined ? 4 : 8),
          border: Border.all(color: border, width: changed || warn ? 1.6 : 1),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: _monoFamily,
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: warn
                ? _dangling
                : pointer
                ? kod.accent
                : muted
                ? kod.inkMuted
                : kod.ink,
          ),
        ),
      ),
    );
  }
}

/// Arrows from pointers to what they point at, arcing over the boxes.
class MemoryArrowPainter extends CustomPainter {
  final List<(Offset, Offset, bool)> arrows;
  final Color color;
  final Color danglingColor;
  MemoryArrowPainter(this.arrows, this.color, this.danglingColor);

  @override
  void paint(Canvas canvas, Size size) {
    for (final (from, to, dangling) in arrows) {
      final paint = Paint()
        ..color = (dangling ? danglingColor : color).withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8;
      final Path path;
      final Offset tip;
      if ((to.dy - from.dy).abs() > 20) {
        // Between rows or areas: a gentle S curve.
        final mid = (to.dy - from.dy) / 2;
        path = Path()
          ..moveTo(from.dx, from.dy)
          ..cubicTo(from.dx, from.dy + mid, to.dx, to.dy - mid, to.dx, to.dy);
        tip = Offset(0, mid.sign);
      } else {
        // Same row: an arc over both boxes, landing on the target's top.
        final lift = 18 + (to.dx - from.dx).abs() * 0.08;
        final top = (from.dy < to.dy ? from.dy : to.dy) - lift;
        path = Path()
          ..moveTo(from.dx, from.dy)
          ..cubicTo(from.dx, top, to.dx, top, to.dx, to.dy);
        tip = const Offset(0, 1);
      }
      canvas.drawPath(path, paint);
      // The arrowhead, pointing along the last bit of the curve.
      final head = Path()
        ..moveTo(to.dx, to.dy)
        ..lineTo(to.dx - 5, to.dy - 8 * tip.dy)
        ..lineTo(to.dx + 5, to.dy - 8 * tip.dy)
        ..close();
      canvas.drawPath(head, Paint()..color = paint.color);
    }
  }

  @override
  bool shouldRepaint(MemoryArrowPainter old) => old.arrows != arrows || old.color != color;
}
