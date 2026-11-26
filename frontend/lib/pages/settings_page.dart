import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../state/preferences.dart';

// Design tokens — kept in sync with the rest of the app.
const _kAccent   = Color(0xFFAF4C00);
const _kBg       = Color(0xFFE3E2E2);
const _kText     = Color(0xFF111111);
const _kSubtitle = Color(0xAA000000);

/// One row on the settings page. [available] is false for settings whose
/// feature isn't built yet (see docs/accessibility-plan.md): they show a
/// "Yakında" badge and can't be changed here, though presets still store them.
class _Item {
  final String key;
  final String title;
  final String description;
  final bool available;
  final List<(Object, String)>? choiceLabels; // (value, label); null → on/off switch
  const _Item(this.key, this.title, this.description,
      {this.available = false, this.choiceLabels});
}

class _Group {
  final String title;
  final IconData icon;
  final List<_Item> items;
  const _Group(this.title, this.icon, this.items);
}

const _groups = <_Group>[
  _Group('Görünüm ve hareket', Icons.visibility_rounded, [
    _Item('textScale', 'Yazı boyutu', 'Tüm sayfalardaki yazıları büyütür.',
        available: true, choiceLabels: [(1.0, 'Normal'), (1.15, 'Büyük'), (1.3, 'Çok büyük')]),
    _Item('reduceMotion', 'Hareketi azalt',
        'Sayfa geçişleri, kayarak gelen kartlar, videolar ve konfeti durur. "Sistem" cihazının ayarını izler.',
        available: true, choiceLabels: [('system', 'Sistem'), ('on', 'Açık'), ('off', 'Kapalı')]),
    _Item('calmVisuals', 'Sade görünüm', 'Arka plan videosu ve parıltılar olmaz, renkler yumuşar.',
        available: true),
    _Item('celebration', 'Doğru cevapta kutlama', 'Konfeti, sade bir ✓ mesajı ya da hiçbiri.',
        available: true, choiceLabels: [('full', 'Konfeti'), ('quiet', 'Sade'), ('off', 'Kapalı')]),
    _Item('lineSpacing', 'Satır aralığı', 'Okumayı kolaylaştırmak için satırları açar.',
        available: true, choiceLabels: [('normal', 'Normal'), ('relaxed', 'Geniş')]),
    _Item('readingFont', 'Okuma dostu yazı tipi',
        'Lexend: okuma akıcılığı için tasarlanmış, harfleri daha kolay ayırt edilen bir yazı tipi.',
        available: true),
  ]),
  _Group('Odak', Icons.center_focus_strong_rounded, [
    _Item('editorFocus', 'Sade editör', 'Editörde yalnızca kod ve terminal görünür; Koda bir tık uzakta.'),
    _Item('simpleDashboard', 'Tek kartlık ana ekran', 'Ana ekranda yalnızca sıradaki problem gösterilir.'),
    _Item('currentLineHighlight', 'Bulunduğun satırı vurgula', 'İmlecin olduğu satır hafifçe renklenir.'),
    _Item('focusTimer', 'Odak zamanlayıcısı', 'Çalışma ve mola sürelerini hatırlatır. Durdurmanın cezası yok.',
        choiceLabels: [('off', 'Kapalı'), ('15-5', '15 / 5 dk'), ('25-5', '25 / 5 dk')]),
    _Item('movementReminder', 'Hareket molası hatırlatıcısı', 'Uzun süre çalışınca kısa bir mola önerir.'),
  ]),
  _Group('Koda ve ipuçları', Icons.chat_bubble_outline_rounded, [
    _Item('kodaTone', 'Koda\'nın üslubu', 'Sade: düz ve net cümleler, emoji ya da deyim yok.',
        choiceLabels: [('warm', 'Sıcak'), ('plain', 'Sade')]),
    _Item('kodaLength', 'Cevap uzunluğu', 'Kısa: en fazla 2–3 cümle.',
        choiceLabels: [('normal', 'Normal'), ('short', 'Kısa')]),
    _Item('progressiveHints', 'İpuçları teker teker', 'Her seferinde bir ipucu; istersen sonrakini açarsın.'),
    _Item('stepChecklists', 'Adım adım problemler', 'Her problem küçük, işaretlenebilir adımlara bölünür.'),
    _Item('showToasts', 'Bilgi mesajları', 'Örneğin "Son oturum" bildirimi. Hata mesajları her zaman gösterilir.',
        available: true),
    _Item('rotateTips', 'İpucu kartı kendiliğinden değişsin', 'Kapalıyken ipucu sen istediğinde değişir.',
        available: true),
  ]),
  _Group('Baskıyı azalt', Icons.spa_rounded, [
    _Item('showStreak', 'Günlük seriyi göster', 'Kapalıyken seri sayacı ve gün noktaları görünmez.'),
    _Item('restDays', 'Dinlenme günü', 'Haftada bir gün ara vermek seriyi bozmaz.'),
    _Item('showLeaderboard', 'Liderlik tablosunu göster', 'Kapalıyken sıralama kartı görünmez.'),
    _Item('hideMeFromLeaderboard', 'Beni sıralamada gösterme', 'Adın liderlik tablosunda yer almaz.'),
  ]),
  _Group('Okuma', Icons.record_voice_over_rounded, [
    _Item('readAloud', 'Sesli okuma', 'Problem metnini ve Koda\'nın cevaplarını Türkçe sesle okur.'),
  ]),
];

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = PreferencesScope.of(context);

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () => context.go('/dashboard'),
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: const Text("Dashboard'a Dön"),
                        style: TextButton.styleFrom(foregroundColor: _kAccent),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => _confirmReset(context),
                        style: TextButton.styleFrom(foregroundColor: _kSubtitle),
                        child: const Text('Varsayılanlara dön'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Semantics(
                    header: true,
                    child: const Text('Erişilebilirlik',
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: _kText)),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'KodLearn\'ü sana uygun hâle getir. Değişiklikler hemen uygulanır ve hesabına kaydedilir.',
                    style: TextStyle(fontSize: 14, color: _kSubtitle, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  _sectionTitle('Hazır modlar'),
                  const SizedBox(height: 4),
                  const Text(
                    'Bir mod birkaç ayarı birlikte açar. İstediğin kadar modu birleştirebilir, sonra tek tek ayarları değiştirebilirsin.',
                    style: TextStyle(fontSize: 13, color: _kSubtitle, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(builder: (context, c) {
                    final wide = c.maxWidth > 640;
                    final cards = [
                      for (final p in kPreferencePresets)
                        _PresetCard(preset: p, active: prefs.presetActive(p)),
                    ];
                    return wide
                        ? IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                for (var i = 0; i < cards.length; i++) ...[
                                  if (i > 0) const SizedBox(width: 12),
                                  Expanded(child: cards[i]),
                                ],
                              ],
                            ),
                          )
                        : Column(
                            children: [
                              for (final card in cards)
                                Padding(padding: const EdgeInsets.only(bottom: 12), child: card),
                            ],
                          );
                  }),
                  const SizedBox(height: 28),
                  for (final g in _groups) ...[
                    _GroupCard(group: g, prefs: prefs),
                    const SizedBox(height: 16),
                  ],
                  const Text(
                    '"Yakında" yazan ayarlar henüz hazır değil. Bir mod seçersen bu ayarlar da kaydedilir ve hazır olduklarında kendiliğinden çalışır.',
                    style: TextStyle(fontSize: 12, color: _kSubtitle, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Semantics(
        header: true,
        child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _kText)),
      );

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Varsayılanlara dön'),
        content: const Text('Tüm erişilebilirlik ayarların ilk hâline döner.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Vazgeç')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: _kAccent),
            child: const Text('Sıfırla'),
          ),
        ],
      ),
    );
    if (ok == true) await appPreferences.resetAll();
  }
}

class _PresetCard extends StatelessWidget {
  final PreferencePreset preset;
  final bool active;
  const _PresetCard({required this.preset, required this.active});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: active,
      label: '${preset.title}. ${preset.description}',
      excludeSemantics: true,
      child: Material(
        color: active ? _kAccent.withValues(alpha: 0.08) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: active ? _kAccent : _kAccent.withValues(alpha: 0.18),
            width: active ? 2 : 1.5,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => appPreferences.togglePreset(preset),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(preset.icon, color: _kAccent, size: 26),
                    const Spacer(),
                    Icon(
                      active ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                      color: active ? _kAccent : _kSubtitle,
                      size: 22,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(preset.title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _kText)),
                const SizedBox(height: 4),
                Text(preset.description,
                    style: const TextStyle(fontSize: 13, color: _kSubtitle, height: 1.45)),
                const SizedBox(height: 10),
                Text(active ? 'Açık · kapatmak için dokun' : 'Açmak için dokun',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: active ? _kAccent : _kSubtitle)),
              ],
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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kAccent.withValues(alpha: 0.18), width: 1.5),
      ),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Row(
              children: [
                Icon(group.icon, color: _kAccent, size: 20),
                const SizedBox(width: 10),
                Text(group.title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _kText)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < group.items.length; i++) ...[
            if (i > 0) Divider(height: 1, color: Colors.black.withValues(alpha: 0.06)),
            _ItemRow(item: group.items[i], value: prefs.get(group.items[i].key)),
          ],
        ],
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
    final labels = item.choiceLabels;
    final enabled = item.available;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(item.title,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: enabled ? _kText : _kText.withValues(alpha: 0.55))),
            if (!enabled)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('Yakında',
                    style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: _kSubtitle)),
              ),
          ],
        ),
        const SizedBox(height: 3),
        Text(item.description,
            style: TextStyle(
                fontSize: 12.5,
                height: 1.45,
                color: enabled ? _kSubtitle : _kSubtitle.withValues(alpha: 0.45))),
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
          visualDensity: VisualDensity.compact,
        ),
        segments: [
          for (final (choice, label) in labels)
            ButtonSegment<Object>(value: choice, label: Text(label)),
        ],
        selected: {value},
        onSelectionChanged: enabled ? (s) => appPreferences.set(item.key, s.first) : null,
      );
    }

    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: LayoutBuilder(builder: (context, c) {
        // Side by side on wide screens; stacked when the row is narrow or
        // the text is scaled up, so nothing gets squeezed.
        if (c.maxWidth > 560) {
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
      }),
    );
    // A switch row reads as one control ("Bilgi mesajları, switch, off").
    // Segmented rows stay separate so each segment can be chosen.
    return labels == null ? MergeSemantics(child: row) : row;
  }
}
