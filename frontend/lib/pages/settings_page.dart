import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../state/preferences.dart';
import '../widgets/kodlearn_page.dart';
import '../theme/kod_palette.dart';
import '../l10n/languages.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Palette — matches dashboard_page.dart.
// ─────────────────────────────────────────────────────────────────────────────
Color get _kText => kod.ink;
Color get _kSubtitle => kod.inkMuted;
Color get _kAccent => kod.accent;
Color get _kAccentLight => kod.accentLight;
Color get _kSuccess => kod.success;

/// One row on the settings page. [available] is false for settings whose
/// feature isn't built yet (see docs/accessibility-plan.md): they show a
/// "Yakında" badge and can't be changed here, though presets still store them.
class _Item {
  final String key;
  final String title;
  final String description;
  final bool available;
  final List<(Object, String)>? choiceLabels; // (value, label); null → on/off switch
  const _Item(this.key, this.title, this.description, {this.available = false, this.choiceLabels});

  String labelFor(Object value, AppLocalizations l) {
    final labels = choiceLabels;
    if (labels == null) return value == true ? l.choiceOn : l.choiceOff;
    for (final (choice, label) in labels) {
      if (choice == value) return label;
    }
    return '$value';
  }
}

class _Group {
  final String title;
  final IconData icon;
  final List<_Item> items;
  const _Group(this.title, this.icon, this.items);
}

/// All settings rows, in the current language. Language names are never
/// translated, so a learner can always find their own.
List<_Group> _groupsFor(AppLocalizations l) => [
  _Group(l.setGroupLook, Icons.visibility_rounded, [
    _Item(
      'language',
      l.languageTitle,
      l.languageDescription,
      available: true,
      choiceLabels: [('system', l.languageSystem), for (final (code, name) in kAppLanguages) (code, name)],
    ),
    _Item(
      'theme',
      l.setTheme,
      l.setThemeDesc,
      available: true,
      choiceLabels: [('system', l.choiceSystem), ('light', l.themeLight), ('dark', l.themeDark)],
    ),
    _Item(
      'textScale',
      l.setTextSize,
      l.setTextSizeDesc,
      available: true,
      choiceLabels: [(1.0, l.choiceNormal), (1.15, l.textLarge), (1.3, l.textXLarge)],
    ),
    _Item(
      'reduceMotion',
      l.setReduceMotion,
      l.setReduceMotionDesc,
      available: true,
      choiceLabels: [('system', l.choiceSystem), ('on', l.choiceOn), ('off', l.choiceOff)],
    ),
    _Item('calmVisuals', l.setCalmVisuals, l.setCalmVisualsDesc, available: true),
    _Item(
      'celebration',
      l.setCelebration,
      l.setCelebrationDesc,
      available: true,
      choiceLabels: [('full', l.celebrationConfetti), ('quiet', l.choicePlain), ('off', l.choiceOff)],
    ),
    _Item(
      'lineSpacing',
      l.setLineSpacing,
      l.setLineSpacingDesc,
      available: true,
      choiceLabels: [('normal', l.choiceNormal), ('relaxed', l.spacingRelaxed)],
    ),
    _Item(
      'readingFont',
      l.setReadingFont,
      l.setReadingFontDesc,
      available: true,
    ),
  ]),
  _Group(l.setGroupFocus, Icons.center_focus_strong_rounded, [
    _Item(
      'editorFocus',
      l.setEditorFocus,
      l.setEditorFocusDesc,
      available: true,
    ),
    _Item(
      'simpleDashboard',
      l.setSimpleDashboard,
      l.setSimpleDashboardDesc,
      available: true,
    ),
    _Item(
      'currentLineHighlight',
      l.setLineHighlight,
      l.setLineHighlightDesc,
      available: true,
    ),
    _Item(
      'taskCardOpen',
      l.setTaskCardOpen,
      l.setTaskCardOpenDesc,
      available: true,
    ),
    _Item(
      'focusTimer',
      l.setFocusTimer,
      l.setFocusTimerDesc,
      available: true,
      choiceLabels: [('off', l.choiceOff), ('15-5', l.timer15), ('25-5', l.timer25)],
    ),
    _Item(
      'movementReminder',
      l.setMovementReminder,
      l.setMovementReminderDesc,
      available: true,
    ),
  ]),
  _Group(l.setGroupKoda, Icons.chat_bubble_outline_rounded, [
    _Item(
      'kodaTone',
      l.setKodaTone,
      l.setKodaToneDesc,
      available: true,
      choiceLabels: [('warm', l.toneWarm), ('plain', l.tonePlain)],
    ),
    _Item(
      'kodaLength',
      l.setKodaLength,
      l.setKodaLengthDesc,
      available: true,
      choiceLabels: [('normal', l.choiceNormal), ('short', l.lengthShort)],
    ),
    _Item(
      'progressiveHints',
      l.setProgressiveHints,
      l.setProgressiveHintsDesc,
      available: true,
    ),
    _Item(
      'stepChecklists',
      l.setStepChecklists,
      l.setStepChecklistsDesc,
      available: true,
    ),
    _Item(
      'showToasts',
      l.setShowToasts,
      l.setShowToastsDesc,
      available: true,
    ),
    _Item(
      'rotateTips',
      l.setRotateTips,
      l.setRotateTipsDesc,
      available: true,
    ),
  ]),
  _Group(l.setGroupPressure, Icons.spa_rounded, [
    _Item('showStreak', l.setShowStreak, l.setShowStreakDesc, available: true),
    _Item(
      'restDays',
      l.setRestDays,
      l.setRestDaysDesc,
      available: true,
    ),
    _Item('showLeaderboard', l.setShowLeaderboard, l.setShowLeaderboardDesc, available: true),
    _Item(
      'hideMeFromLeaderboard',
      l.setHideMe,
      l.setHideMeDesc,
      available: true,
    ),
    _Item('reviewDeck', l.setReviewDeck, l.setReviewDeckDesc, available: true),
    _Item('mistakeNotebook', l.setMistakeNotebook, l.setMistakeNotebookDesc, available: true),
    _Item(
      'shareInsights',
      l.setShareInsights,
      l.setShareInsightsDesc,
      available: true,
      choiceLabels: [('yes', l.insightsChoiceYes), ('no', l.insightsChoiceNo), ('ask', l.insightsChoiceAsk)],
    ),
  ]),
  _Group(l.setGroupReading, Icons.record_voice_over_rounded, [
    _Item(
      'readAloud',
      l.setReadAloud,
      l.setReadAloudDesc,
      available: true,
    ),
  ]),
];

Iterable<_Item> _allItemsFor(AppLocalizations l) => _groupsFor(l).expand((g) => g.items);

// ─────────────────────────────────────────────────────────────────────────────
// ─────────────────────────────────────────────────────────────────────────────
// Page — dashboard layout (widgets/kodlearn_page.dart): back button | banner +
// "Ayarlar" panel | summary cards.
// ─────────────────────────────────────────────────────────────────────────────

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = PreferencesScope.of(context);
    final changed = prefs.toMap().length;
    final activePresets = kPreferencePresets.where(prefs.presetActive).map((p) => p.titleIn(context.l10n)).toList();

    return KodPageLayout(
      banner: PageBanner(
        leading: const BannerIconTile(icon: Icons.accessibility_new_rounded),
        title: context.l10n.pageAccessibility,
        subtitle: context.l10n.setBannerSubtitle,
        actions: [
          BannerButton(
            icon: Icons.privacy_tip_outlined,
            label: context.l10n.privacyTitle,
            iconOnly: true,
            onPressed: () => context.push('/privacy'),
          ),
          BannerButton(
            icon: Icons.restart_alt_rounded,
            label: context.l10n.setResetDefaults,
            onPressed: changed == 0 ? null : () => _confirmReset(context),
          ),
        ],
        summary: BannerSummaryCard(
          stats: [
            BannerStat(
              icon: Icons.tune_rounded,
              label: context.l10n.setActiveModes,
              value: activePresets.isEmpty ? context.l10n.none : activePresets.join(', '),
            ),
            BannerStat(
              icon: Icons.edit_note_rounded,
              label: context.l10n.setChangedCount,
              value: changed == 0 ? context.l10n.setDefault : '$changed',
            ),
          ],
        ),
      ),
      panel: (scrollable) => ContentPanel(
        title: context.l10n.setSettings,
        subtitle: context.l10n.setSettingsHint,
        scrollable: scrollable,
        child: _SettingsContent(prefs: prefs),
      ),
      right: [
        _ChangedCard(prefs: prefs),
        // Only while some settings are still "coming soon" (all are built now).
        if (_allItemsFor(context.l10n).any((i) => !i.available)) const _ComingSoonCard(),
        const _ShortcutCard(),
      ],
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: kod.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          context.l10n.setResetDefaults,
          style: TextStyle(fontWeight: FontWeight.bold, color: _kText),
        ),
        content: Text(context.l10n.setResetBody, style: TextStyle(color: _kSubtitle)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.l10n.cancel, style: TextStyle(color: _kSubtitle)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: _kAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: Text(context.l10n.setReset),
          ),
        ],
      ),
    );
    if (ok == true) await appPreferences.resetAll();
  }
}

/// Inside the "Ayarlar" panel: presets first, then every settings group.
class _SettingsContent extends StatelessWidget {
  final AppPreferences prefs;
  const _SettingsContent({required this.prefs});

  @override
  Widget build(BuildContext context) {
    final groups = _groupsFor(context.l10n);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(Icons.auto_awesome_rounded, context.l10n.setPresets),
        const SizedBox(height: 4),
        Text(
          context.l10n.setPresetsDesc,
          style: TextStyle(fontSize: 12, color: _kSubtitle, height: PreferencesScope.readingHeight(context, 1.45)),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, c) {
            final chips = [for (final p in kPreferencePresets) _PresetChip(preset: p, active: prefs.presetActive(p))];
            // Side by side when each chip gets a comfortable width; stacked
            // otherwise (narrow screens, very large text).
            final perChip = (c.maxWidth - 24) / chips.length;
            final scale = MediaQuery.textScalerOf(context).scale(1);
            if (perChip >= 190 * scale) {
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < chips.length; i++) ...[
                      if (i > 0) const SizedBox(width: 12),
                      Expanded(child: chips[i]),
                    ],
                  ],
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < chips.length; i++) ...[if (i > 0) const SizedBox(height: 12), chips[i]],
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        for (var i = 0; i < groups.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _GroupCard(group: groups[i], prefs: prefs),
        ],
      ],
    );
  }
}

class _PresetChip extends StatelessWidget {
  final PreferencePreset preset;
  final bool active;
  const _PresetChip({required this.preset, required this.active});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: active,
      label: '${preset.titleIn(context.l10n)}. ${preset.descriptionIn(context.l10n)}',
      excludeSemantics: true,
      child: GlassCard(
        borderColor: active ? _kAccent : null,
        borderWidth: active ? 2 : 1.5,
        child: Material(
          color: active ? _kAccent.withValues(alpha: 0.06) : Colors.transparent,
          child: InkWell(
            onTap: () => appPreferences.togglePreset(preset),
            focusColor: _kAccent.withValues(alpha: 0.10),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon and check on their own row, so the title below gets
                  // the chip's full width.
                  Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          gradient: active
                              ? LinearGradient(
                                  colors: [_kAccent, _kAccentLight],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )
                              : null,
                          color: active ? null : _kAccent.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(preset.icon, color: active ? Colors.white : _kAccent, size: 22),
                      ),
                      const Spacer(),
                      Icon(
                        active ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                        color: active ? _kAccent : _kSubtitle.withValues(alpha: 0.4),
                        size: 22,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    active ? context.l10n.presetBadgeOn : context.l10n.presetBadge,
                    style: TextStyle(
                      fontSize: 11,
                      color: active ? _kAccent : _kSubtitle,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    preset.titleIn(context.l10n),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _kText),
                  ),
                  const SizedBox(height: 6),
                  Text(preset.descriptionIn(context.l10n), style: TextStyle(fontSize: 12, color: _kSubtitle, height: 1.45)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  final _Group group;
  final AppPreferences prefs;
  const _GroupCard({required this.group, required this.prefs});

  @override
  Widget build(BuildContext context) {
    final changed = group.items.where((i) => prefs.toMap().containsKey(i.key)).length;
    return GlassCard(
      borderColor: changed > 0 ? _kAccent.withValues(alpha: 0.35) : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: SectionHeader(group.icon, group.title)),
                if (changed > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _kAccent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      context.l10n.setGroupChanged(changed),
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: _kAccent),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            for (var i = 0; i < group.items.length; i++) ...[
              if (i > 0) Divider(height: 1, color: _kText.withValues(alpha: 0.06)),
              _ItemRow(item: group.items[i], value: prefs.get(group.items[i].key)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Roughly how wide a row's control is: a switch, or a segmented button
/// whose segments grow with their labels (long in German, large text).
double _controlWidth(BuildContext context, List<(Object, String)>? labels) {
  if (labels == null) return 60;
  final style = Theme.of(context).textTheme.labelLarge;
  final scaler = MediaQuery.textScalerOf(context);
  var width = 0.0;
  for (final (_, label) in labels) {
    final painter = TextPainter(
      text: TextSpan(text: label, style: style),
      textDirection: Directionality.of(context),
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    width += painter.width + 26; // segment padding and divider
  }
  return width;
}

class _ItemRow extends StatelessWidget {
  final _Item item;
  final Object value;
  const _ItemRow({required this.item, required this.value});

  @override
  Widget build(BuildContext context) {
    final labels = item.choiceLabels;
    final enabled = item.available;
    final title = item.title;
    final description = item.description;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: enabled ? _kText : _kText.withValues(alpha: 0.5),
              ),
            ),
            if (!enabled)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _kText.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  context.l10n.comingSoon,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: _kSubtitle),
                ),
              ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          description,
          style: TextStyle(
            fontSize: 12,
            height: PreferencesScope.readingHeight(context, 1.45),
            color: enabled ? _kSubtitle : _kSubtitle.withValues(alpha: 0.45),
          ),
        ),
      ],
    );

    final Widget control;
    if (labels == null) {
      control = Switch(
        value: value as bool,
        activeThumbColor: Colors.white,
        activeTrackColor: _kAccent,
        onChanged: enabled ? (v) => appPreferences.set(item.key, v) : null,
      );
    } else {
      control = SegmentedButton<Object>(
        showSelectedIcon: false,
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: _kAccent.withValues(alpha: 0.12),
          selectedForegroundColor: _kAccent,
          foregroundColor: _kText,
          side: BorderSide(color: _kAccent.withValues(alpha: 0.25)),
          visualDensity: VisualDensity.compact,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        segments: [for (final (choice, label) in labels) ButtonSegment<Object>(value: choice, label: Text(label))],
        selected: {value},
        onSelectionChanged: enabled ? (s) => appPreferences.set(item.key, s.first) : null,
      );
    }

    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: LayoutBuilder(
        builder: (context, c) {
          // Side by side when there's room; stacked when the row is narrow or
          // the text is scaled up, so nothing gets squeezed.
          if (c.maxWidth > 520 && c.maxWidth - 16 - _controlWidth(context, labels) >= 220) {
            return Row(
              children: [
                Expanded(child: text),
                const SizedBox(width: 16),
                control,
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [text, const SizedBox(height: 10), control],
          );
        },
      ),
    );
    // A switch row reads as one control ("Bilgi mesajları, switch, off").
    // Segmented rows stay separate so each segment can be chosen.
    return labels == null ? MergeSemantics(child: row) : row;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Right: summary cards
// ─────────────────────────────────────────────────────────────────────────────

/// What differs from the defaults — so the learner can always see exactly
/// what they changed (predictability).
class _ChangedCard extends StatelessWidget {
  final AppPreferences prefs;
  const _ChangedCard({required this.prefs});

  @override
  Widget build(BuildContext context) {
    final changed = _allItemsFor(context.l10n).where((i) => prefs.toMap().containsKey(i.key)).toList();
    return GlassCard(
      borderColor: _kAccent.withValues(alpha: 0.3),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(Icons.tune_rounded, context.l10n.setChangedTitle),
            const SizedBox(height: 14),
            if (changed.isEmpty)
              Text(context.l10n.setAllDefault, style: TextStyle(fontSize: 12, color: _kSubtitle))
            else
              for (final item in changed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: (item.available ? _kSuccess : _kSubtitle).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          item.available ? Icons.check_rounded : Icons.schedule_rounded,
                          size: 13,
                          color: item.available ? _kSuccess : _kSubtitle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${item.title}: ',
                                style: TextStyle(color: _kSubtitle),
                              ),
                              TextSpan(
                                text: item.labelFor(prefs.get(item.key), context.l10n),
                                style: TextStyle(fontWeight: FontWeight.w700, color: _kText),
                              ),
                            ],
                          ),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _ComingSoonCard extends StatelessWidget {
  const _ComingSoonCard();

  @override
  Widget build(BuildContext context) {
    final all = _allItemsFor(context.l10n);
    final upcoming = all.where((i) => !i.available).length;
    final ready = all.length - upcoming;
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(Icons.schedule_rounded, context.l10n.comingSoon),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.ready,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _kText),
                ),
                Text('$ready/${all.length}', style: TextStyle(fontSize: 11, color: _kSubtitle)),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: ready / all.length,
                minHeight: 6,
                backgroundColor: _kAccent.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation<Color>(_kAccent),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              context.l10n.setComingSoonDesc(upcoming),
              style: TextStyle(fontSize: 12, color: _kSubtitle, height: PreferencesScope.readingHeight(context, 1.5)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(Icons.keyboard_rounded, context.l10n.setShortcut),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final k in const ['⌘ / Ctrl', 'K'])
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _kText.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: _kText.withValues(alpha: 0.1)),
                    ),
                    child: Text(
                      k,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _kText),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              context.l10n.setShortcutDesc,
              style: TextStyle(fontSize: 12, color: _kSubtitle, height: PreferencesScope.readingHeight(context, 1.5)),
            ),
          ],
        ),
      ),
    );
  }
}
