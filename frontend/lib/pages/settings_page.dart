import 'package:flutter/material.dart';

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

  String labelFor(Object value) {
    final labels = choiceLabels;
    if (labels == null) return value == true ? 'Açık' : 'Kapalı';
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

const _groups = <_Group>[
  _Group('Görünüm ve hareket', Icons.visibility_rounded, [
    // Title, description and "Sistem" come from the translation files
    // (see _ItemRow); the other rows move there in i18n Phase 1.
    _Item(
      'language',
      'Dil',
      '',
      available: true,
      choiceLabels: [('system', 'Sistem'), ('tr', 'Türkçe'), ('en', 'English'), ('de', 'Deutsch')],
    ),
    _Item(
      'theme',
      'Tema',
      'Koyu tema ışığa duyarlı gözleri dinlendirir. "Sistem" cihazının açık/koyu ayarını izler.',
      available: true,
      choiceLabels: [('system', 'Sistem'), ('light', 'Açık'), ('dark', 'Koyu')],
    ),
    _Item(
      'textScale',
      'Yazı boyutu',
      'Tüm sayfalardaki yazıları büyütür.',
      available: true,
      choiceLabels: [(1.0, 'Normal'), (1.15, 'Büyük'), (1.3, 'Çok büyük')],
    ),
    _Item(
      'reduceMotion',
      'Hareketi azalt',
      'Sayfa geçişleri, kayarak gelen kartlar, videolar ve konfeti durur. "Sistem" cihazının ayarını izler.',
      available: true,
      choiceLabels: [('system', 'Sistem'), ('on', 'Açık'), ('off', 'Kapalı')],
    ),
    _Item('calmVisuals', 'Sade görünüm', 'Arka plan videosu ve parıltılar olmaz, renkler yumuşar.', available: true),
    _Item(
      'celebration',
      'Doğru cevapta kutlama',
      'Konfeti, sade bir ✓ mesajı ya da hiçbiri.',
      available: true,
      choiceLabels: [('full', 'Konfeti'), ('quiet', 'Sade'), ('off', 'Kapalı')],
    ),
    _Item(
      'lineSpacing',
      'Satır aralığı',
      'Okumayı kolaylaştırmak için satırları açar.',
      available: true,
      choiceLabels: [('normal', 'Normal'), ('relaxed', 'Geniş')],
    ),
    _Item(
      'readingFont',
      'Okuma dostu yazı tipi',
      'Lexend: okuma akıcılığı için tasarlanmış, harfleri daha kolay ayırt edilen bir yazı tipi.',
      available: true,
    ),
  ]),
  _Group('Odak', Icons.center_focus_strong_rounded, [
    _Item(
      'editorFocus',
      'Sade editör',
      "Editör, Koda paneli kapalı açılır; yalnızca görev, kod ve terminal görünür. Koda üst çubukta bir tık uzakta.",
      available: true,
    ),
    _Item(
      'simpleDashboard',
      'Tek kartlık ana ekran',
      'Ana ekranda yalnızca sıradaki problem büyük bir kartta gösterilir. Tüm liste bir tık uzakta.',
      available: true,
    ),
    _Item(
      'currentLineHighlight',
      'Bulunduğun satırı vurgula',
      'Editörde imlecin olduğu satır hafifçe renklenir; yerini kaybetmezsin.',
      available: true,
    ),
    _Item(
      'taskCardOpen',
      'Görev kartı açık başlasın',
      'Editörde görev metni ve beklenen çıktı en üstte açık durur.',
      available: true,
    ),
    _Item(
      'focusTimer',
      'Odak zamanlayıcısı',
      'Editörde üst çubuğa sakin bir sayaç ekler. Sen başlatırsın; dakika dakika ilerler, molada kalkmanı önerir. Durdurmanın cezası yok.',
      available: true,
      choiceLabels: [('off', 'Kapalı'), ('15-5', '15 / 5 dk'), ('25-5', '25 / 5 dk')],
    ),
    _Item(
      'movementReminder',
      'Hareket molası hatırlatıcısı',
      '40 dakika kesintisiz kod yazınca kısa bir mola önerir. 5 dakikalık ara molayı sıfırlar.',
      available: true,
    ),
  ]),
  _Group('Koda ve ipuçları', Icons.chat_bubble_outline_rounded, [
    _Item(
      'kodaTone',
      'Koda\'nın üslubu',
      'Sade: kısa, düz, somut cümleler; emoji, deyim ya da abartılı övgü yok. Sıcak: cesaretlendirici öğretmen.',
      available: true,
      choiceLabels: [('warm', 'Sıcak'), ('plain', 'Sade')],
    ),
    _Item(
      'kodaLength',
      'Cevap uzunluğu',
      'Kısa: en fazla 2–3 cümle.',
      available: true,
      choiceLabels: [('normal', 'Normal'), ('short', 'Kısa')],
    ),
    _Item(
      'progressiveHints',
      'İpuçları teker teker',
      'Önce yönlendirme, sonra satır, sonra neyin yanlış olduğu. Kodu hiç vermez; sonrakini sen istersin.',
      available: true,
    ),
    _Item(
      'stepChecklists',
      'Adım adım problemler',
      'Görev kartında problem 3-5 küçük adıma bölünür; işaretledikçe ilerleme çubuğu dolar. Koda sıradaki adıma odaklanır.',
      available: true,
    ),
    _Item(
      'showToasts',
      'Bilgi mesajları',
      'Örneğin "Son oturum" bildirimi. Hata mesajları her zaman gösterilir.',
      available: true,
    ),
    _Item(
      'rotateTips',
      'İpucu kartı kendiliğinden değişsin',
      'Kapalıyken ipucu sen istediğinde değişir.',
      available: true,
    ),
  ]),
  _Group('Baskıyı azalt', Icons.spa_rounded, [
    _Item('showStreak', 'Günlük seriyi göster', 'Kapalıyken seri sayacı ve gün noktaları görünmez.', available: true),
    _Item(
      'restDays',
      'Dinlenme günü',
      'Haftada bir gün ara vermek seriyi bozmaz. O gün haftalık satırda ay simgesiyle görünür.',
      available: true,
    ),
    _Item('showLeaderboard', 'Liderlik tablosunu göster', 'Kapalıyken sıralama kartı görünmez.', available: true),
    _Item(
      'hideMeFromLeaderboard',
      'Beni sıralamada gösterme',
      'Adın liderlik tablosunda kimseye görünmez; sıralama senden sonrakilerle devam eder.',
      available: true,
    ),
  ]),
  _Group('Okuma', Icons.record_voice_over_rounded, [
    _Item(
      'readAloud',
      'Sesli okuma',
      "Görev metninin ve Koda'nın cevaplarının yanına bir hoparlör düğmesi ekler; tarayıcının Türkçe sesiyle okur. Metin cihazından çıkmaz. Cihazında Türkçe ses yoksa düğme görünmez.",
      available: true,
    ),
  ]),
];

Iterable<_Item> get _allItems => _groups.expand((g) => g.items);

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
    final activePresets = kPreferencePresets.where(prefs.presetActive).map((p) => p.title).toList();

    return KodPageLayout(
      banner: PageBanner(
        leading: const BannerIconTile(icon: Icons.accessibility_new_rounded),
        title: 'Erişilebilirlik',
        subtitle: "KodLearn'ü sana uygun hâle getir. Değişiklikler hemen uygulanır.",
        actions: [
          BannerButton(
            icon: Icons.restart_alt_rounded,
            label: 'Varsayılanlara dön',
            onPressed: changed == 0 ? null : () => _confirmReset(context),
          ),
        ],
        summary: BannerSummaryCard(
          stats: [
            BannerStat(
              icon: Icons.tune_rounded,
              label: 'Açık modlar',
              value: activePresets.isEmpty ? 'Yok' : activePresets.join(', '),
            ),
            BannerStat(
              icon: Icons.edit_note_rounded,
              label: 'Değişen ayar',
              value: changed == 0 ? 'Varsayılan' : '$changed',
            ),
          ],
        ),
      ),
      panel: (scrollable) => ContentPanel(
        title: 'Ayarlar',
        subtitle: 'Hazır modlar ve tüm erişilebilirlik ayarları',
        scrollable: scrollable,
        child: _SettingsContent(prefs: prefs),
      ),
      right: [
        _ChangedCard(prefs: prefs),
        const _ComingSoonCard(),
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
          'Varsayılanlara dön',
          style: TextStyle(fontWeight: FontWeight.bold, color: _kText),
        ),
        content: Text('Tüm erişilebilirlik ayarların ilk hâline döner.', style: TextStyle(color: _kSubtitle)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Vazgeç', style: TextStyle(color: _kSubtitle)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: _kAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Sıfırla'),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(Icons.auto_awesome_rounded, 'Hazır Modlar'),
        const SizedBox(height: 4),
        Text(
          'Bir mod birkaç ayarı birlikte açar. İstediğin kadar modu birleştirebilir, sonra tek tek değiştirebilirsin.',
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
        for (var i = 0; i < _groups.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _GroupCard(group: _groups[i], prefs: prefs),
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
      label: '${preset.title}. ${preset.description}',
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
                    active ? 'AÇIK' : 'HAZIR MOD',
                    style: TextStyle(
                      fontSize: 11,
                      color: active ? _kAccent : _kSubtitle,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    preset.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _kText),
                  ),
                  const SizedBox(height: 6),
                  Text(preset.description, style: TextStyle(fontSize: 12, color: _kSubtitle, height: 1.45)),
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
                      '$changed değişti',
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

class _ItemRow extends StatelessWidget {
  final _Item item;
  final Object value;
  const _ItemRow({required this.item, required this.value});

  @override
  Widget build(BuildContext context) {
    var labels = item.choiceLabels;
    final enabled = item.available;
    var title = item.title;
    var description = item.description;
    if (item.key == 'language') {
      final l = context.l10n;
      title = l.languageTitle;
      description = l.languageDescription;
      labels = [('system', l.languageSystem), for (final (code, name) in kAppLanguages) (code, name)];
    }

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
                  'Yakında',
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
          if (c.maxWidth > 520) {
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
    final changed = _allItems.where((i) => prefs.toMap().containsKey(i.key)).toList();
    return GlassCard(
      borderColor: _kAccent.withValues(alpha: 0.3),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(Icons.tune_rounded, 'Değişen Ayarlar'),
            const SizedBox(height: 14),
            if (changed.isEmpty)
              Text('Tüm ayarlar varsayılan.', style: TextStyle(fontSize: 12, color: _kSubtitle))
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
                                text: '${item.key == 'language' ? context.l10n.languageTitle : item.title}: ',
                                style: TextStyle(color: _kSubtitle),
                              ),
                              TextSpan(
                                text: item.labelFor(prefs.get(item.key)),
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
    final upcoming = _allItems.where((i) => !i.available).length;
    final ready = _allItems.length - upcoming;
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(Icons.schedule_rounded, 'Yakında'),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hazır',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _kText),
                ),
                Text('$ready/${_allItems.length}', style: TextStyle(fontSize: 11, color: _kSubtitle)),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: ready / _allItems.length,
                minHeight: 6,
                backgroundColor: _kAccent.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation<Color>(_kAccent),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '"Yakında" yazan $upcoming ayar henüz hazır değil. Bir mod seçersen onlar da kaydedilir ve hazır olduklarında kendiliğinden çalışır.',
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
            const SectionHeader(Icons.keyboard_rounded, 'Kısayol'),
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
              'Her sayfadan bu ekrana gelmek için kısayola bas ve "Erişilebilirlik" yaz.',
              style: TextStyle(fontSize: 12, color: _kSubtitle, height: PreferencesScope.readingHeight(context, 1.5)),
            ),
          ],
        ),
      ),
    );
  }
}
