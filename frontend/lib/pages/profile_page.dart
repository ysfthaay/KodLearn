import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/problems.dart';
import '../state/preferences.dart';
import '../widgets/activity_heatmap.dart';
import '../widgets/kodlearn_page.dart';
import '../widgets/notify.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Profile — same layout as the accessibility page and the dashboard
// (widgets/kodlearn_page.dart): back button | banner with name, level and
// stats + "İlerleme" panel (heatmap, chapters) | progress summary cards.
// ─────────────────────────────────────────────────────────────────────────────
const _kText = Color(0xFF111111);
const _kSubtitle = Color(0xAA000000);
const _kAccent = Color(0xFFAF4C00);
const _kSuccess = Color(0xFF10B981);
const _kWarning = Color(0xFFF59E0B);
const _kDanger = Color(0xFFEF4444);
const _kSurface = Color(0xFFFFFFFF);

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, this.testUserData});

  /// Tests only: show this user doc instead of loading from Firebase.
  @visibleForTesting
  final Map<String, dynamic>? testUserData;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? _userData;
  bool _isLoading = true;
  String? _loadError;

  // Chapter names matching dashboard
  final List<String> _chapterNames = [
    'C Diline Giriş',
    'Akış Kontrolü',
    'Fonksiyonlar',
    'Diziler',
    'İşaretçiler',
    'Yapı ve Dosya',
  ];

  // Shared catalog — same list as the dashboard and command palette.
  final List<Map<String, dynamic>> problems = kProblemsAsLegacyMap();

  @override
  void initState() {
    super.initState();
    final testData = widget.testUserData;
    if (testData != null) {
      _userData = testData;
      _isLoading = false;
    } else {
      _loadUserData();
    }
  }

  Future<void> _loadUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }
    if (mounted && !_isLoading) setState(() => _isLoading = true);
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (mounted) {
        setState(() {
          _userData = doc.data();
          _loadError = null;
          _isLoading = false;
        });
      }
    } catch (e) {
      // Without this the spinner never stops when Firestore rejects the
      // read (e.g. permission-denied from security rules).
      debugPrint('Profil yüklenemedi: $e');
      if (mounted) {
        setState(() {
          _loadError = e is FirebaseException && e.code == 'permission-denied'
              ? 'Profil verilerine erişim izni yok.'
              : 'Profil yüklenemedi. Bağlantını kontrol edip tekrar dene.';
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildLoadError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline_rounded, size: 40, color: _kDanger),
          const SizedBox(height: 12),
          Text(
            _loadError!,
            style: const TextStyle(fontSize: 14, color: _kText),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () => context.go('/dashboard'),
                child: const Text("Dashboard'a Dön", style: TextStyle(color: _kSubtitle)),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _loadUserData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Tekrar Dene'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Parses the dailyActivity map from the user doc into a typed
  // Map<String, int>. Returns an empty map if the field doesn't exist yet.
  Map<String, int> _readActivity() {
    final raw = _userData?['dailyActivity'];
    if (raw is! Map) return const {};
    final out = <String, int>{};
    raw.forEach((k, v) {
      if (k is String && v is num) out[k] = v.toInt();
    });
    return out;
  }

  // Groups problems by chapter and returns completion info
  List<Map<String, dynamic>> _getChapterStats(List<String> completed) {
    return List.generate(_chapterNames.length, (i) {
      final chapterProblems = problems.where((p) => p['chapterIndex'] == i).toList();
      final doneCount = chapterProblems.where((p) => completed.contains(p['id'])).length;
      return {
        'name': _chapterNames[i],
        'total': chapterProblems.length,
        'done': doneCount,
        'problems': chapterProblems,
      };
    });
  }

  Future<void> _showEditDialog() async {
    final nameController = TextEditingController(text: _userData?['name'] ?? '');
    final surnameController = TextEditingController(text: _userData?['surname'] ?? '');
    bool isSaving = false;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: _kSurface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text(
            'Profili Düzenle',
            style: TextStyle(fontWeight: FontWeight.bold, color: _kText),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInput(nameController, 'Ad', Icons.person_outline),
              const SizedBox(height: 12),
              _buildInput(surnameController, 'Soyad', Icons.person_outline),
              const SizedBox(height: 20),
              Divider(color: _kText.withOpacity(0.1)),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    Navigator.pop(context);
                    await _confirmDeleteAccount();
                  },
                  icon: const Icon(Icons.delete_forever, color: _kDanger),
                  label: const Text('Hesabımı Sil', style: TextStyle(color: _kDanger)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _kDanger),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('İptal', style: TextStyle(color: _kSubtitle)),
            ),
            ElevatedButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      if (nameController.text.trim().isEmpty || surnameController.text.trim().isEmpty) return;
                      setDialogState(() => isSaving = true);
                      final user = FirebaseAuth.instance.currentUser;
                      if (user != null) {
                        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
                          'name': nameController.text.trim(),
                          'surname': surnameController.text.trim(),
                        });
                      }
                      if (mounted) {
                        Navigator.pop(context);
                        await _loadUserData();
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: _kAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: isSaving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('Kaydet'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDeleteAccount() async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _kSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.warning_rounded, color: _kDanger),
            SizedBox(width: 8),
            Text('Hesabı Sil', style: TextStyle(color: _kDanger)),
          ],
        ),
        content: const Text(
          'Hesabını silmek istediğine emin misin? Bu işlem geri alınamaz.',
          style: TextStyle(color: _kSubtitle),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Vazgeç', style: TextStyle(color: _kSubtitle)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await _deleteAccount();
            },
            style: ElevatedButton.styleFrom(backgroundColor: _kDanger, foregroundColor: Colors.white),
            child: const Text('Evet, Sil'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteAccount() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      await FirebaseFirestore.instance.collection('users').doc(user.uid).delete();
      await user.delete();
      if (mounted) context.go('/');
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Hesap silinemedi. Çıkış yapıp tekrar giriş yaptıktan sonra dene.', kind: MessageKind.error);
      }
    }
  }

  String _levelText(String? level) {
    switch (level) {
      case 'beginner':
        return 'Başlangıç';
      case 'intermediate':
        return 'Orta Seviye';
      case 'advanced':
        return 'İleri Seviye';
      default:
        return 'Başlangıç';
    }
  }

  Color _levelColor(String? level) {
    switch (level) {
      case 'beginner':
        return _kSuccess;
      case 'intermediate':
        return _kAccent;
      case 'advanced':
        return _kDanger;
      default:
        return _kSuccess;
    }
  }

  Color _difficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Kolay':
        return _kSuccess;
      case 'Orta':
        return _kWarning;
      case 'Zor':
        return _kDanger;
      default:
        return Colors.grey;
    }
  }

  Widget _buildInput(TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: _kText, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: _kSubtitle, fontSize: 14),
        prefixIcon: const Icon(Icons.person_outline, size: 18, color: _kSubtitle),
        filled: true,
        fillColor: Colors.white.withOpacity(0.6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _kAccent.withOpacity(0.15)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _kAccent.withOpacity(0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _kAccent, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  // ── Per-chapter progress row ──
  Widget _buildChapterProgress(Map<String, dynamic> chapter, List<String> completed) {
    final int done = chapter['done'] as int;
    final int total = chapter['total'] as int;
    final double pct = total == 0 ? 0 : done / total;
    final bool allDone = done == total;

    return GlassCard(
      borderColor: allDone ? _kSuccess.withOpacity(0.35) : null,
      child: Theme(
        // copyWith keeps the app theme (reading font, line spacing).
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          iconColor: _kAccent,
          collapsedIconColor: _kSubtitle,
          title: Row(
            children: [
              // progress circle
              SizedBox(
                width: 38,
                height: 38,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: pct,
                      strokeWidth: 3,
                      backgroundColor: _kText.withOpacity(0.08),
                      valueColor: AlwaysStoppedAnimation<Color>(allDone ? _kSuccess : _kAccent),
                    ),
                    Text(
                      '$done',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: allDone ? _kSuccess : _kText),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chapter['name'],
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _kText),
                    ),
                    const SizedBox(height: 2),
                    Text('$done / $total problem', style: const TextStyle(fontSize: 11, color: _kSubtitle)),
                  ],
                ),
              ),
              if (allDone)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: _kSuccess.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                  child: const Text(
                    '✓ Tamam',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: _kSuccess),
                  ),
                ),
            ],
          ),
          children: (chapter['problems'] as List<Map<String, dynamic>>).map((p) {
            final isDone = completed.contains(p['id']);
            final diffColor = _difficultyColor(p['difficulty']);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    isDone ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                    size: 18,
                    color: isDone ? _kSuccess : _kSubtitle.withOpacity(0.4),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      p['title'],
                      style: TextStyle(
                        fontSize: 13,
                        color: isDone ? _kText : _kSubtitle,
                        fontWeight: isDone ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: diffColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      p['difficulty'],
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: diffColor),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ── Right column cards ──

  Widget _buildOverallProgress(int completedCount, int totalCount) {
    final pct = totalCount == 0 ? 0.0 : completedCount / totalCount;
    return GlassCard(
      borderColor: _kAccent.withValues(alpha: 0.3),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(Icons.donut_large_rounded, 'Genel İlerleme'),
            const SizedBox(height: 16),
            Center(
              child: Semantics(
                label: 'Genel ilerleme yüzde ${(pct * 100).round()}',
                excludeSemantics: true,
                child: SizedBox(
                  width: 110,
                  height: 110,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 110,
                        height: 110,
                        child: CircularProgressIndicator(
                          value: pct,
                          strokeWidth: 10,
                          backgroundColor: _kText.withValues(alpha: 0.08),
                          valueColor: const AlwaysStoppedAnimation<Color>(_kAccent),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${(pct * 100).round()}%',
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _kText),
                          ),
                          const Text('tamam', style: TextStyle(fontSize: 10, color: _kSubtitle)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                '$completedCount / $totalCount problem',
                style: const TextStyle(fontSize: 12, color: _kSubtitle, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDifficultyCard(List<String> completed) {
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(Icons.bar_chart_rounded, 'Zorluk Dağılımı'),
            const SizedBox(height: 16),
            for (final (diff, color) in const [('Kolay', _kSuccess), ('Orta', _kWarning), ('Zor', _kDanger)])
              Builder(
                builder: (context) {
                  final total = problems.where((p) => p['difficulty'] == diff).length;
                  final done = problems.where((p) => p['difficulty'] == diff && completed.contains(p['id'])).length;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                diff,
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _kText),
                              ),
                            ),
                            Text('$done/$total', style: const TextStyle(fontSize: 11, color: _kSubtitle)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: total == 0 ? 0 : done / total,
                            minHeight: 6,
                            backgroundColor: color.withValues(alpha: 0.12),
                            valueColor: AlwaysStoppedAnimation<Color>(color),
                            semanticsLabel: '$diff: $done / $total tamamlandı',
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentCard(List<String> completed) {
    // Most recently completed first (completedProblems is in solve order).
    final recent = completed.reversed.take(5).toList();
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(Icons.history_rounded, 'Son Tamamlananlar'),
            const SizedBox(height: 12),
            if (recent.isEmpty)
              const Text('Henüz tamamlanan problem yok.', style: TextStyle(fontSize: 12, color: _kSubtitle))
            else
              for (final id in recent)
                Builder(
                  builder: (context) {
                    final prob = problems.firstWhere(
                      (p) => p['id'] == id,
                      orElse: () => <String, dynamic>{'title': id, 'difficulty': ''},
                    );
                    final diff = (prob['difficulty'] ?? '') as String;
                    final diffColor = _difficultyColor(diff);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: _kSuccess.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.check_rounded, size: 14, color: _kSuccess),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              prob['title'] as String,
                              style: const TextStyle(fontSize: 12, color: _kText, fontWeight: FontWeight.w500),
                            ),
                          ),
                          if (diff.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: diffColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                diff,
                                style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: diffColor),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: kPageBg,
        body: Center(child: CircularProgressIndicator(color: _kAccent)),
      );
    }
    if (_loadError != null) {
      return Scaffold(backgroundColor: kPageBg, body: _buildLoadError());
    }

    final completed = List<String>.from(_userData?['completedProblems'] ?? []);
    final totalScore = _userData?['totalScore'] ?? 0;
    final streak = _userData?['streak'] ?? 0;
    final level = _userData?['level'] as String?;
    final name = (_userData?['name'] ?? '') as String;
    final surname = (_userData?['surname'] ?? '') as String;
    final fullName = '$name $surname'.trim();
    final email = widget.testUserData != null
        ? (_userData?['email'] ?? '') as String
        : FirebaseAuth.instance.currentUser?.email ?? '';
    final chapterStats = _getChapterStats(completed);

    return KodPageLayout(
      banner: PageBanner(
        leading: BannerIconTile(letter: name.isNotEmpty ? name[0].toUpperCase() : '?', size: 56, radius: 18),
        title: fullName.isEmpty ? 'Profilim' : fullName,
        subtitle: email,
        badge: _LevelBadge(text: _levelText(level), color: _levelColor(level)),
        actions: [
          BannerButton(
            icon: Icons.accessibility_new_rounded,
            label: 'Erişilebilirlik',
            iconOnly: true,
            onPressed: () => context.go('/settings'),
          ),
          BannerButton(icon: Icons.edit_rounded, label: 'Profili Düzenle', onPressed: _showEditDialog),
        ],
        summary: BannerSummaryCard(
          stats: [
            BannerStat(icon: Icons.star_rounded, label: 'Toplam Puan', value: '$totalScore'),
            BannerStat(
              icon: Icons.check_circle_rounded,
              label: 'Tamamlanan',
              value: '${completed.length}/${problems.length}',
            ),
            // Hidden with "Günlük seriyi göster" off.
          if (PreferencesScope.of(context).showStreak)
            BannerStat(icon: Icons.local_fire_department_rounded, label: 'Günlük Seri', value: '$streak gün'),
          ],
        ),
      ),
      panel: (scrollable) => ContentPanel(
        title: 'İlerleme',
        subtitle: 'Aktiviten ve bölüm bölüm ilerlemen',
        scrollable: scrollable,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // GitHub-style 52-week activity grid, from dailyActivity on the
            // user doc. Scrolls sideways when the panel is narrower.
            ActivityHeatmap(activity: _readActivity()),
            const SizedBox(height: 28),
            const SectionHeader(Icons.menu_book_rounded, 'Bölüm İlerlemesi'),
            const SizedBox(height: 12),
            for (var i = 0; i < chapterStats.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              _buildChapterProgress(chapterStats[i], completed),
            ],
          ],
        ),
      ),
      right: [
        _buildOverallProgress(completed.length, problems.length),
        _buildDifficultyCard(completed),
        _buildRecentCard(completed),
      ],
    );
  }
}

/// Level pill under the name — same shape as before, on the dark banner.
class _LevelBadge extends StatelessWidget {
  final String text;
  final Color color;
  const _LevelBadge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }
}
