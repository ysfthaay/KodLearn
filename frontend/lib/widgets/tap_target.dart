import 'package:flutter/material.dart';

/// Drop-in replacement for `GestureDetector(onTap:, child:)` on KodLearn's
/// custom buttons (accessibility Phase 7):
///
/// - reachable with Tab, activated with Enter or Space,
/// - a visible focus ring when focused from the keyboard (not on mouse
///   clicks),
/// - announced as a button by screen readers; disabled when [onTap] is
///   null. Text inside [child] becomes the spoken label; icon-only buttons
///   pass [label].
class KodTapTarget extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final String? label;
  final BorderRadius borderRadius;

  /// Lets a parent move focus between targets (e.g. arrow keys in a list).
  final FocusNode? focusNode;

  const KodTapTarget({
    super.key,
    required this.child,
    required this.onTap,
    this.label,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
    this.focusNode,
  });

  @override
  State<KodTapTarget> createState() => _KodTapTargetState();
}

class _KodTapTargetState extends State<KodTapTarget> {
  bool _showFocus = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: FocusableActionDetector(
        focusNode: widget.focusNode,
        enabled: enabled,
        mouseCursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowFocusHighlight: (v) => setState(() => _showFocus = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) {
            widget.onTap?.call();
            return null;
          }),
        },
        child: GestureDetector(
          onTap: widget.onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            foregroundDecoration: _showFocus
                ? BoxDecoration(
                    borderRadius: widget.borderRadius,
                    border: Border.all(color: const Color(0xFF2563EB), width: 2.5),
                  )
                : null,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
