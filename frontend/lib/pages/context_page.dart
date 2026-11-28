import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/course_content.dart';
import '../state/preferences.dart';
import '../widgets/staggered_fade_in.dart';
import '../widgets/tap_target.dart';
import '../theme/kod_palette.dart';
import '../l10n/languages.dart';
import '../data/lessons.dart';
import '../services/lesson_progress.dart';
import '../services/review_store.dart';
import '../widgets/lesson_player.dart';
import '../widgets/insights_consent.dart';

// Design tokens — kept in sync with the rest of the app.
Color get _kAccent => kod.accent;
Color get _kAccentLight => kod.accentLight;
Color get _kBg => kod.bg;
Color get _kText => kod.ink;
Color get _kSubtitle => kod.inkMuted;

/// Per-topic theory / tutorial page reachable at `/context/:topicId`.
///
/// The catalog of topics lives in [kCourseContent]. The detailed content
/// (theory text, examples, diagrams, tutorial steps) is intentionally left
/// as placeholder sections — they'll be filled in later. The page is built
/// so that swapping a placeholder for real content is a localized edit.
class ContextPage extends StatelessWidget {
  final String topicId;

  /// Opens the lesson on this card (0-based), e.g. from the editor's
  /// "Need a refresher?" link. Saved progress is used otherwise.
  final int? card;

  const ContextPage({super.key, required this.topicId, this.card});

  @override
  Widget build(BuildContext context) {
    final hit = findTopicById(topicId);

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: hit == null
            ? _NotFound(topicId: topicId)
            : _TopicView(topic: hit.topic, chapter: hit.chapter, card: card),
      ),
    );
  }
}

class _TopicView extends StatelessWidget {
  final CourseTopic topic;
  final CourseChapter chapter;
  final int? card;
  const _TopicView({required this.topic, required this.chapter, this.card});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 28),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 880),
          child: StaggeredGroup(
            interval: Duration(milliseconds: 75),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Top nav row ──
                StaggeredChild(
                  index: 0,
                  // Wraps on phones and with large text: the chapter name
                  // moves under the back button instead of overflowing.
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      _BackTile(onTap: () => context.go('/dashboard')),
                      TextButton.icon(
                        onPressed: () => context.go('/glossary'),
                        icon: const Icon(Icons.menu_book_rounded, size: 16),
                        label: Text(context.l10n.glossaryTitle),
                        style: TextButton.styleFrom(foregroundColor: _kAccent),
                      ),
                      Text(
                        chapter.title,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _kAccent.withOpacity(0.85),
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // ── Hero card with topic title ──
                StaggeredChild(
                  index: 1,
                  child: _HeroCard(topic: topic, chapter: chapter),
                ),
                SizedBox(height: 22),

                // ── The lesson, or placeholders until it's written ──
                if (lessonFor(topic.id) != null)
                  StaggeredChild(
                    index: 2,
                    child: _LessonSection(topicId: topic.id, lesson: lessonFor(topic.id)!, card: card),
                  )
                else ...[
                  StaggeredChild(
                    index: 2,
                    child: _Section(
                      icon: Icons.menu_book_rounded,
                      title: context.l10n.topicExplanation,
                      body: _PlaceholderText(context.l10n.topicExplanationSoon),
                    ),
                  ),
                  SizedBox(height: 16),
                  StaggeredChild(
                    index: 3,
                    child: _Section(
                      icon: Icons.code_rounded,
                      title: context.l10n.topicExampleCode,
                      body: _CodePlaceholder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  StaggeredChild(
                    index: 4,
                    child: _Section(
                      icon: Icons.school_rounded,
                      title: context.l10n.topicWalkthrough,
                      body: _PlaceholderText(context.l10n.topicWalkthroughSoon),
                    ),
                  ),
                ],
                const SizedBox(height: 16),

                // ── CTA: jump to practice ──
                StaggeredChild(
                  index: 5,
                  child: _PracticeCta(onTap: () => context.go('/dashboard')),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Sub-components
// ─────────────────────────────────────────────────────────────────────────────

/// The lesson player plus its saved place (docs/lessons-plan.md, Phase 0):
/// it resumes on the last card seen, saves each card change, and asks the
/// server for the lesson points on the last card.
class _LessonSection extends StatefulWidget {
  final String topicId;
  final Lesson lesson;
  final int? card;
  const _LessonSection({required this.topicId, required this.lesson, this.card});

  @override
  State<_LessonSection> createState() => _LessonSectionState();
}

class _LessonSectionState extends State<_LessonSection> {
  late int _startCard = widget.card ?? 0;

  @override
  void initState() {
    super.initState();
    if (widget.card != null) return; // a link asked for this card
    loadLessonProgress(widget.topicId).then((p) {
      // A finished lesson starts again at the beginning.
      if (mounted && !p.finished && p.card > 0) setState(() => _startCard = p.card);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LessonPlayer(
      topicId: widget.topicId,
      lesson: widget.lesson,
      initialCard: _startCard,
      linkedCard: widget.card,
      onCardChanged: (card) => saveLessonCard(widget.topicId, card),
      onFinished: () async {
        final result = await completeLesson(widget.topicId);
        if (result != null && context.mounted && PreferencesScope.of(context).reviewDeck) {
          unawaited(addLessonToReviewDeck(ReviewStoreScope.of(context), widget.topicId));
        }
        // Card insights: asked once, after the first finished lesson.
        if (context.mounted && PreferencesScope.of(context).shareInsights == 'ask') await askToShareInsights(context);
        return result;
      },
      onPractice: () => context.go('/dashboard'),
      onPracticeProblem: (id) => context.go('/editor?id=$id'),
    );
  }
}

class _BackTile extends StatefulWidget {
  final VoidCallback onTap;
  const _BackTile({required this.onTap});

  @override
  State<_BackTile> createState() => _BackTileState();
}

class _BackTileState extends State<_BackTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: KodTapTarget(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          transform: Matrix4.translationValues(_hovered ? -2 : 0, 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: kod.surface.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _kAccent.withOpacity(0.25), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(_hovered ? 0.10 : 0.06),
                blurRadius: _hovered ? 18 : 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: _kAccent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.arrow_back_rounded, color: _kAccent, size: 15),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  context.l10n.backToDashboard,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: _kText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  final CourseTopic topic;
  final CourseChapter chapter;
  const _HeroCard({required this.topic, required this.chapter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_kAccent, _kAccentLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: _kAccent.withOpacity(0.36),
            blurRadius: 32,
            offset: const Offset(0, 14),
          ),
          BoxShadow(
            color: _kAccent.withOpacity(0.18),
            blurRadius: 60,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.25)),
            ),
            child: const Icon(Icons.code_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chapter.title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  topic.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.tag_rounded, size: 12, color: Colors.white),
                      SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          // Visible to the user, also matches the route segment.
                          // Useful while content is sparse.
                          context.l10n.topicId,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  topic.id,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget body;
  const _Section({required this.icon, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 22),
      decoration: BoxDecoration(
        color: kod.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _kAccent.withOpacity(0.18), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: _kAccent.withOpacity(0.04),
            blurRadius: 40,
            spreadRadius: 2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: _kAccent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: _kAccent, size: 17),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _kText,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          body,
        ],
      ),
    );
  }
}

class _PlaceholderText extends StatelessWidget {
  final String text;
  const _PlaceholderText(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: _kAccent.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _kAccent.withOpacity(0.18),
          style: BorderStyle.solid,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.construction_rounded, size: 16, color: _kAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: _kSubtitle,
                height: PreferencesScope.readingHeight(context, 1.55),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CodePlaceholder extends StatelessWidget {
  const _CodePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '// ${context.l10n.topicCodeSoon}\n'
        '// printf("Hello, KodLearn!\\n");',
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 13,
          color: Color(0xFF98C379),
          height: 1.55,
        ),
      ),
    );
  }
}

class _PracticeCta extends StatefulWidget {
  final VoidCallback onTap;
  const _PracticeCta({required this.onTap});

  @override
  State<_PracticeCta> createState() => _PracticeCtaState();
}

class _PracticeCtaState extends State<_PracticeCta> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: KodTapTarget(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
          decoration: BoxDecoration(
            color: kod.surface.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _kAccent.withOpacity(0.4), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: _kAccent.withOpacity(_hovered ? 0.22 : 0.12),
                blurRadius: _hovered ? 24 : 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_kAccent, _kAccentLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.fitness_center_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.topicPracticeTitle,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: _kText,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      context.l10n.topicPracticeBody,
                      style: TextStyle(fontSize: 12, color: _kSubtitle),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_rounded, color: _kAccent, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotFound extends StatelessWidget {
  final String topicId;
  const _NotFound({required this.topicId});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _kAccent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.search_off_rounded, color: _kAccent, size: 28),
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.topicNotFound,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _kText,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                context.l10n.topicNotFoundBody(topicId),
                style: TextStyle(color: _kSubtitle, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              _BackTile(onTap: () => context.go('/dashboard')),
            ],
          ),
        ),
      ),
    );
  }
}
