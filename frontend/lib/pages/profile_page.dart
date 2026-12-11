import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/problems.dart';
import '../state/preferences.dart';
import '../widgets/activity_heatmap.dart';
import '../widgets/kodlearn_page.dart';
import '../widgets/notify.dart';
import '../theme/kod_palette.dart';
import '../l10n/languages.dart';
import '../data/course_content.dart';
import '../data/content_translation.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Profile — same layout as the accessibility page and the dashboard
// (widgets/kodlearn_page.dart): back button | banner with name, level and
// stats + "İlerleme" panel (heatmap, chapters) | progress summary cards.
// ─────────────────────────────────────────────────────────────────────────────
Color get _kText => kod.ink;
Color get _kSubtitle => kod.inkMuted;
Color get _kAccent => kod.accent;
Color get _kSuccess => kod.success;
Color get _kWarning => kod.warning;
Color get _kDanger => kod.danger;
Color get _kSurface => kod.surface;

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

  // Chapter names matching the dashboard, in the app's language.
  List<String> get _chapterNames => [for (final c in kCourseContent) shortChapterTitle(c.title)];

  // Shared catalog — same list as the dashboard and command palette.
  List<Map<String, dynamic>> get problems => kProblemsAsLegacyMap();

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
              ? context.l10n.profileNoAccess
              : context.l10n.profileLoadFailed;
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
          Icon(Icons.error_outline_rounded, size: 40, color: _kDanger),
          const SizedBox(height: 12),
          Text(
            _loadError!,
            style: TextStyle(fontSize: 14, color: _kText),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () => context.go('/dashboard'),
                child: Text(context.l10n.backToDashboard, style: TextStyle(color: _kSubtitle)),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _loadUserData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(context.l10n.tryAgain),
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
          title: Text(
            context.l10n.profileEdit,
            style: TextStyle(fontWeight: FontWeight.bold, color: _kText),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInput(nameController, context.l10n.authFirstName, Icons.person_outline),
              const SizedBox(height: 12),
              _buildInput(surnameController, context.l10n.authLastName, Icons.person_outline),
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
                  icon: Icon(Icons.delete_forever, color: _kDanger),
                  label: Text(context.l10n.profileDeleteMine, style: TextStyle(color: _kDanger)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: _kDanger),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(context.l10n.cancel, style: TextStyle(color: _kSubtitle)),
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
                  : Text(context.l10n.save),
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
        title: Row(
          children: [
            Icon(Icons.warning_rounded, color: _kDanger),
            SizedBox(width: 8),
            Text(context.l10n.profileDeleteTitle, style: TextStyle(color: _kDanger)),
          ],
        ),
        content: Text(
          context.l10n.profileDeleteBody,
          style: TextStyle(color: _kSubtitle),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.cancel, style: TextStyle(color: _kSubtitle)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await _deleteAccount();
            },
            style: ElevatedButton.styleFrom(backgroundColor: _kDanger, foregroundColor: Colors.white),
            child: Text(context.l10n.profileDeleteConfirm),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteAccount() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      final doc = FirebaseFirestore.instance.collection('users').doc(user.uid);
      // Deleting a doc leaves its subcollections behind, so the run history
      // (with code) and editor drafts go first (KVKK: the right to erasure,
      // docs/kvkk-review.md).
      for (final sub in ['sessions', 'editorSessions']) {
        while (true) {
          final page = await doc.collection(sub).limit(200).get();
          if (page.docs.isEmpty) break;
          final batch = FirebaseFirestore.instance.batch();
          for (final d in page.docs) {
            batch.delete(d.reference);
          }
          await batch.commit();
        }
      }
      await doc.delete();
      await user.delete();
      if (mounted) context.go('/');
    } catch (e) {
      if (mounted) {
        showMessage(context, context.l10n.profileDeleteFailed, kind: MessageKind.error);
      }
    }
  }

  String _levelText(String? level) {
    switch (level) {
      case 'beginner':
        return context.l10n.levelBeginner;
      case 'intermediate':
        return context.l10n.levelIntermediate;
      case 'advanced':
        return context.l10n.levelAdvanced;
      default:
        return context.l10n.levelBeginner;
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
      style: TextStyle(color: _kText, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: _kSubtitle, fontSize: 14),
        prefixIcon: Icon(Icons.person_outline, size: 18, color: _kSubtitle),
        filled: true,
        fillColor: kod.surface.withValues(alpha: 0.6),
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
          borderSide: BorderSide(color: _kAccent, width: 1.5),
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
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _kText),
                    ),
                    const SizedBox(height: 2),
                    Text(context.l10n.problemsDoneOf(done, total), style: TextStyle(fontSize: 11, color: _kSubtitle)),
                  ],
                ),
              ),
              if (allDone)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: _kSuccess.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                  child: Text(
                    context.l10n.chapterDone,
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
                      difficultyLabel(context.l10n, p['difficulty']),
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
            SectionHeader(Icons.donut_large_rounded, context.l10n.overallProgress),
            const SizedBox(height: 16),
            Center(
              child: Semantics(
                label: context.l10n.overallProgressLabel((pct * 100).round()),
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
                          valueColor: AlwaysStoppedAnimation<Color>(_kAccent),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.l10n.percent((pct * 100).round()),
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _kText),
                          ),
                          Text(context.l10n.progressRingDone, style: TextStyle(fontSize: 10, color: _kSubtitle)),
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
                context.l10n.problemsDoneOf(completedCount, totalCount),
                style: TextStyle(fontSize: 12, color: _kSubtitle, fontWeight: FontWeight.w500),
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
            SectionHeader(Icons.bar_chart_rounded, context.l10n.difficultySplit),
            const SizedBox(height: 16),
            for (final (diff, color) in [('Kolay', _kSuccess), ('Orta', _kWarning), ('Zor', _kDanger)])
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
                                difficultyLabel(context.l10n, diff),
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _kText),
                              ),
                            ),
                            Text('$done/$total', style: TextStyle(fontSize: 11, color: _kSubtitle)),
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
                            semanticsLabel: context.l10n.difficultyDoneLabel(difficultyLabel(context.l10n, diff), done, total),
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
            SectionHeader(Icons.history_rounded, context.l10n.recentlyCompleted),
            const SizedBox(height: 12),
            if (recent.isEmpty)
              Text(context.l10n.noCompletedYet, style: TextStyle(fontSize: 12, color: _kSubtitle))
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
                            child: Icon(Icons.check_rounded, size: 14, color: _kSuccess),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              prob['title'] as String,
                              style: TextStyle(fontSize: 12, color: _kText, fontWeight: FontWeight.w500),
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
                                difficultyLabel(context.l10n, diff),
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
      return Scaffold(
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
        title: fullName.isEmpty ? context.l10n.myProfile : fullName,
        subtitle: email,
        badge: _LevelBadge(text: _levelText(level), color: _levelColor(level)),
        actions: [
          BannerButton(
            icon: Icons.accessibility_new_rounded,
            label: context.l10n.pageAccessibility,
            iconOnly: true,
            onPressed: () => context.go('/settings'),
          ),
          BannerButton(
            icon: Icons.menu_book_rounded,
            label: context.l10n.mistakesLink,
            iconOnly: true,
            onPressed: () => context.go('/mistakes'),
          ),
          BannerButton(
            icon: Icons.groups_rounded,
            label: context.l10n.classesLink,
            iconOnly: true,
            onPressed: () => context.go('/classes'),
          ),
          BannerButton(icon: Icons.edit_rounded, label: context.l10n.profileEdit, onPressed: _showEditDialog),
        ],
        summary: BannerSummaryCard(
          stats: [
            BannerStat(icon: Icons.star_rounded, label: context.l10n.totalScore, value: '$totalScore'),
            BannerStat(
              icon: Icons.check_circle_rounded,
              label: context.l10n.completedCount,
              value: '${completed.length}/${problems.length}',
            ),
            // Hidden with "Günlük seriyi göster" off.
          if (PreferencesScope.of(context).showStreak)
            BannerStat(icon: Icons.local_fire_department_rounded, label: context.l10n.dailyStreak, value: context.l10n.daysCount(streak)),
          ],
        ),
      ),
      panel: (scrollable) => ContentPanel(
        title: context.l10n.progress,
        subtitle: context.l10n.progressHint,
        scrollable: scrollable,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // GitHub-style 52-week activity grid, from dailyActivity on the
            // user doc. Scrolls sideways when the panel is narrower.
            ActivityHeatmap(activity: _readActivity()),
            const SizedBox(height: 28),
            SectionHeader(Icons.menu_book_rounded, context.l10n.chapterProgress),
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
