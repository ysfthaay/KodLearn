import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../state/preferences.dart';
import 'staggered_fade_in.dart';
import 'still_ink_background.dart';
import '../theme/kod_palette.dart';
import '../l10n/languages.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Shared page building blocks, taken from the dashboard's design and used by
// the profile and accessibility pages:
//
//   KodPageLayout         1 : 2 : 1 columns like the dashboard (stacked on
//                         narrow screens or with very large text)
//   BackToDashboardButton the only thing in the left column
//   PageBanner            the dark header with the ink background, like the
//                         dashboard's KodLearn header
//   BannerSummaryCard     the white stats card inside the banner
//   ContentPanel          the big white panel, like "Problemler"
//   GlassCard             frosted card used for everything else
//   SectionHeader         small icon tile + bold label
// ─────────────────────────────────────────────────────────────────────────────

Color get kPageBg => kod.bg;
Color get _kText => kod.ink;
Color get _kSubtitle => kod.inkMuted;
Color get _kAccent => kod.accent;

/// Dashboard skeleton. Wide: back button | banner + panel | [right] cards.
/// Narrow (below 1200 px × text scale): one column in the same order, so
/// large text never gets squeezed into narrow columns.
class KodPageLayout extends StatelessWidget {
  final Widget banner;

  /// The white panel under the banner. `scrollable` is true in the wide
  /// layout, where the panel fills the remaining height and scrolls itself.
  final Widget Function(bool scrollable) panel;

  /// Cards for the right column (below the panel on narrow screens).
  final List<Widget> right;

  const KodPageLayout({super.key, required this.banner, required this.panel, required this.right});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPageBg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) {
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            return c.maxWidth >= 1200 * textScale ? _wide() : _narrow();
          },
        ),
      ),
    );
  }

  Widget _wide() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── LEFT: back button only ──
        const Expanded(
          flex: 1,
          child: Padding(
            padding: EdgeInsets.only(top: 40, left: 24, bottom: 24),
            child: StaggeredGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [StaggeredChild(index: 0, child: BackToDashboardButton())],
              ),
            ),
          ),
        ),

        // ── CENTRE: banner + panel ──
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(padding: const EdgeInsets.fromLTRB(24, 40, 24, 0), child: banner),
              Expanded(
                child: StaggeredGroup(
                  child: StaggeredChild(
                    index: 0,
                    child: Padding(padding: const EdgeInsets.fromLTRB(24, 16, 24, 24), child: panel(true)),
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── RIGHT: cards ──
        Expanded(
          flex: 1,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 40, right: 24, bottom: 24),
            child: StaggeredGroup(
              interval: const Duration(milliseconds: 90),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < right.length; i++) ...[
                    if (i > 0) const SizedBox(height: 20),
                    StaggeredChild(index: i, child: right[i]),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _narrow() {
    final items = <Widget>[const BackToDashboardButton(), banner, panel(false), ...right];
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: StaggeredGroup(
            interval: const Duration(milliseconds: 70),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 16),
                  StaggeredChild(index: i, child: items[i]),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Frosted white card.
class GlassCard extends StatelessWidget {
  final Widget child;
  final Color? borderColor;
  final double borderWidth;
  const GlassCard({super.key, required this.child, this.borderColor, this.borderWidth = 1.5});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            decoration: BoxDecoration(
              color: kod.surface.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: borderColor ?? const Color.fromARGB(30, 175, 76, 0), width: borderWidth),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Small accent icon tile + bold label.
class SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  const SectionHeader(this.icon, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(color: _kAccent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 16, color: _kAccent),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              label,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _kText),
            ),
          ),
        ],
      ),
    );
  }
}

/// Full-width card that leads back to the dashboard. Built on InkWell so it
/// is reachable with Tab, activates with Enter/Space, and is announced as a
/// button.
class BackToDashboardButton extends StatefulWidget {
  const BackToDashboardButton({super.key});

  @override
  State<BackToDashboardButton> createState() => _BackToDashboardButtonState();
}

class _BackToDashboardButtonState extends State<BackToDashboardButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final lift = _hovered && !MediaQuery.disableAnimationsOf(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(0, lift ? -2 : 0, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: _hovered
            ? [BoxShadow(color: _kAccent.withValues(alpha: 0.25), blurRadius: 14, offset: const Offset(0, 4))]
            : const [],
      ),
      child: GlassCard(
        child: Material(
          color: Colors.transparent,
          child: Semantics(
            button: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => context.go('/dashboard'),
              onHover: (h) => setState(() => _hovered = h),
              focusColor: _kAccent.withValues(alpha: 0.10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const BannerIconTile(icon: Icons.arrow_back_rounded, size: 40, radius: 12, iconSize: 20),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.backToDashboard,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _kText),
                          ),
                          SizedBox(height: 2),
                          Text(context.l10n.backToDashboardHint, style: TextStyle(fontSize: 12, color: _kSubtitle)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The black → orange → white gradient tile of the KodLearn logo.
class BannerIconTile extends StatelessWidget {
  final IconData? icon;
  final String? letter;
  final double size;
  final double radius;
  final double iconSize;
  const BannerIconTile({super.key, this.icon, this.letter, this.size = 48, this.radius = 16, this.iconSize = 28});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black, _kAccent, Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(radius),
      ),
      alignment: Alignment.center,
      child: letter != null
          ? Text(
              letter!,
              style: TextStyle(color: Colors.white, fontSize: size * 0.45, fontWeight: FontWeight.bold),
            )
          : Icon(icon, color: Colors.white, size: iconSize),
    );
  }
}

/// White-outlined button for the dark banner. On narrow screens it shrinks
/// to an icon button with a tooltip.
class BannerButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  /// Always an icon button (the label becomes its tooltip), for secondary
  /// actions that would otherwise crowd the title.
  final bool iconOnly;

  const BannerButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.iconOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    if (iconOnly || MediaQuery.sizeOf(context).width < 640 || !_labelFits(context)) {
      return IconButton(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon),
        color: Colors.white,
        disabledColor: Colors.white.withValues(alpha: 0.3),
      );
    }
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        disabledForegroundColor: Colors.white.withValues(alpha: 0.35),
        side: BorderSide(color: Colors.white.withValues(alpha: onPressed == null ? 0.15 : 0.4)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}

extension on BannerButton {
  /// Whether the labelled button fits in the room the banner gives each
  /// action. Long labels (German, large text) fall back to the icon button,
  /// so the page title is never squeezed.
  bool _labelFits(BuildContext context) {
    final room = _BannerRoom.of(context);
    if (room == null) return true;
    final painter = TextPainter(
      text: TextSpan(text: label, style: Theme.of(context).textTheme.labelLarge),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    // Icon 16 + gap 8 + horizontal padding 2 × 16 + border.
    return painter.width + 58 <= room;
  }
}

/// The width a [PageBanner] allows each of its actions.
class _BannerRoom extends InheritedWidget {
  final double perAction;
  const _BannerRoom({required this.perAction, required super.child});

  static double? of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<_BannerRoom>()?.perAction;

  @override
  bool updateShouldNotify(_BannerRoom old) => old.perAction != perAction;
}

/// The dark page header: ink background (always the still frame — these
/// pages should be calm), orange border and glow (soft shadow with calm
/// visuals), a title row, and an optional white [summary] card.
class PageBanner extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? subtitle;
  final List<Widget> actions;
  final Widget? summary;

  /// Optional small widget under the subtitle (e.g. the profile's level).
  final Widget? badge;

  const PageBanner({
    super.key,
    required this.leading,
    required this.title,
    this.subtitle,
    this.actions = const [],
    this.summary,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final calm = PreferencesScope.of(context).calmVisuals;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: calm
            ? [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 20, offset: const Offset(0, 8))]
            : [
                BoxShadow(color: _kAccent.withValues(alpha: 0.55), blurRadius: 28),
                BoxShadow(color: _kAccent.withValues(alpha: 0.25), blurRadius: 60, spreadRadius: 4),
              ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF111111),
            borderRadius: BorderRadius.circular(24),
          ),
          // The border is painted on top: the ink background fills right up
          // to the edge, and its square corners can't cover the rounded
          // orange line.
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _kAccent.withValues(alpha: 0.7), width: 1.5),
          ),
          child: Stack(
            children: [
              const Positioned.fill(child: StillInkBackground(darken: 0.45, blur: 3)),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Actions share at most 40% of the row; the title keeps the rest.
                    LayoutBuilder(
                      builder: (context, c) => _BannerRoom(
                        perAction: actions.isEmpty ? c.maxWidth : c.maxWidth * 0.4 / actions.length,
                        child: Row(
                          children: [
                            leading,
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Semantics(
                                    header: true,
                                    child: Text(
                                      title,
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                  ),
                                  if (subtitle != null) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      subtitle!,
                                      style: TextStyle(fontSize: 12.5, color: Colors.white.withValues(alpha: 0.75)),
                                    ),
                                  ],
                                  if (badge != null) ...[const SizedBox(height: 8), badge!],
                                ],
                              ),
                            ),
                            for (final a in actions) ...[const SizedBox(width: 10), a],
                          ],
                        ),
                      ),
                    ),
                    if (summary != null) ...[const SizedBox(height: 20), summary!],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One figure in the banner's white card: icon tile, small label, bold value.
class BannerStat {
  final IconData icon;
  final String label;
  final String value;
  const BannerStat({required this.icon, required this.label, required this.value});
}

/// White card inside the banner, like the dashboard's
/// "Mevcut Seviye | Tamamlanan" card. Stats sit side by side, or stacked on
/// narrow screens.
class BannerSummaryCard extends StatelessWidget {
  final List<BannerStat> stats;
  const BannerSummaryCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final stacked = MediaQuery.sizeOf(context).width < 640;
    final tiles = [for (final s in stats) _StatTile(stat: s)];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kod.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color.fromARGB(55, 175, 76, 0), width: 1.5),
      ),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < tiles.length; i++) ...[if (i > 0) const SizedBox(height: 14), tiles[i]],
              ],
            )
          : Row(
              children: [
                for (var i = 0; i < tiles.length; i++) ...[
                  if (i > 0)
                    Container(
                      width: 1,
                      height: 36,
                      margin: const EdgeInsets.symmetric(horizontal: 14),
                      color: _kText.withValues(alpha: 0.08),
                    ),
                  Expanded(child: tiles[i]),
                ],
              ],
            ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final BannerStat stat;
  const _StatTile({required this.stat});

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Colors.black, Colors.white]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(stat.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(stat.label, style: TextStyle(fontSize: 12, color: _kSubtitle)),
                Text(
                  stat.value,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _kText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The big white panel under the banner, like the dashboard's "Problemler":
/// title, accent subtitle, then [child].
class ContentPanel extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  final bool scrollable;

  const ContentPanel({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.scrollable,
  });

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _kText),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(fontSize: 13, color: _kAccent, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 20),
        child,
      ],
    );
    return Container(
      decoration: BoxDecoration(
        color: kod.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _kAccent.withValues(alpha: 0.22), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.10), blurRadius: 28, offset: const Offset(0, 14)),
          BoxShadow(
            color: _kAccent.withValues(alpha: 0.06),
            blurRadius: 40,
            spreadRadius: 2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: scrollable
            ? SingleChildScrollView(padding: const EdgeInsets.all(24), child: content)
            : Padding(padding: const EdgeInsets.all(24), child: content),
      ),
    );
  }
}
