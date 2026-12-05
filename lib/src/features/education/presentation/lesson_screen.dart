import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_comment.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/lesson_actions.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_progress_bar.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_section_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_tag.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_comment_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_row.dart';
import 'package:material_ui/material_ui.dart';

/// A lesson's overview (5.1, 5.2, 5.10): progress, parts, about, sharing
/// and the latest question. "Continue" opens the next unfinished part.
class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  Lesson? _lesson;
  List<LessonComment> _comments = const [];
  ApiException? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final repo = ref.read(educationRepositoryProvider);
    try {
      final lesson = await repo.lesson(widget.id);
      final comments = await repo.comments(widget.id);
      if (mounted) {
        setState(() {
          _lesson = lesson;
          _comments = comments;
          _error = null;
        });
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _go(String location) async {
    await context.push(location);
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lesson = _lesson;
    return JcScaffold(
      title: l10n.lessonTitle,
      background: const ColoredBox(color: JcColors.canvas),
      child: _error != null
          ? JcStateMessage(
              icon: Icons.menu_book_outlined,
              title: l10n.educationLessonMissing,
              message: _error!.message(l10n),
            )
          : lesson == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(child: _body(lesson)),
                if (!lesson.done)
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton.icon(
                          onPressed: () => _go(
                            Routes.lessonPart(lesson.id, lesson.nextPart),
                          ),
                          icon: const Icon(Icons.play_arrow_outlined),
                          label: Text(
                            l10n.educationContinuePart(
                              lesson.nextPart + 1,
                              lesson.parts.length,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: JcColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _body(Lesson lesson) {
    final l10n = context.l10n;
    final latest = _comments.firstOrNull;
    const muted = TextStyle(fontSize: 12, color: JcColors.muted);
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            EducationTag(
              lesson.subject,
              background: JcColors.softBlue,
              foreground: JcColors.primary,
            ),
            EducationTag(l10n.educationTerm(lesson.term)),
            EducationTag(l10n.educationPartCount(lesson.parts.length)),
            if (lesson.done)
              EducationTag(
                l10n.educationCompleted,
                background: JcColors.tintGreen,
                foreground: JcColors.green,
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          lesson.title,
          style: const TextStyle(
            fontSize: 20,
            height: 1.3,
            fontWeight: FontWeight.w600,
            color: JcColors.navyDark,
          ),
        ),
        Text(
          l10n.educationLessonByline(
            lesson.teacher,
            shortDate(context, lesson.updatedAt),
          ),
          style: muted,
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: JcColors.border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.lessonYourProgress,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Text(
                    l10n.educationPartsDone(
                      lesson.doneParts,
                      lesson.parts.length,
                    ),
                    style: muted,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              EducationProgressBar(
                lesson.progress,
                color: lesson.done ? JcColors.green : JcColors.primary,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      lesson.completedAt == null
                          ? l10n.lessonAutoCompletes
                          : l10n.educationCompletedOn(
                              shortDate(context, lesson.completedAt!),
                            ),
                      style: muted,
                    ),
                  ),
                  Text(
                    '${(lesson.progress * 100).round()}%',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        EducationSectionHeader(l10n.lessonContent),
        const SizedBox(height: 8),
        for (final (i, part) in lesson.parts.indexed) ...[
          LessonRow(
            kind: part.kind,
            title: part.title,
            meta: part.kind == LessonKind.images && part.started
                ? l10n.educationImagesViewed(
                    (part.progress * part.length).round(),
                    part.length,
                  )
                : partMeta(context, part),
            progress: part.progress,
            onTap: () => _go(Routes.lessonPart(lesson.id, i)),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 8),
        Text(
          l10n.lessonAbout,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: JcColors.navyDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          lesson.about,
          style: const TextStyle(fontSize: 14, color: JcColors.muted),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _SmallButton(
              icon: Icons.share_outlined,
              label: l10n.commonShare,
              onPressed: () => shareLesson(context, lesson),
            ),
            const SizedBox(width: 8),
            _SmallButton(
              icon: lesson.saved ? Icons.bookmark : Icons.bookmark_border,
              label: lesson.saved ? l10n.educationSaved : l10n.commonSave,
              onPressed: () async {
                final saved = await toggleSaved(context, ref, lesson);
                if (mounted) setState(() => _lesson = saved);
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        EducationSectionHeader(
          l10n.educationQuestionsTitle,
          action: lesson.commentsOff
              ? null
              : l10n.educationSeeAllCount(_comments.length),
          onAction: () => _go(Routes.lessonComments(lesson.id)),
        ),
        const SizedBox(height: 8),
        if (lesson.commentsOff)
          EducationNotice(l10n.educationCommentsOff)
        else ...[
          if (latest != null) ...[
            LessonCommentCard(
              comment: latest,
              onReply: () => _go(Routes.lessonComments(lesson.id)),
              onReplies: () => _go(Routes.lessonReplies(lesson.id, latest.id)),
            ),
            const SizedBox(height: 8),
          ],
          Material(
            color: Colors.white,
            shape: const StadiumBorder(
              side: BorderSide(color: JcColors.border),
            ),
            child: ListTile(
              shape: const StadiumBorder(),
              dense: true,
              leading: const Icon(Icons.chat_bubble_outline, size: 18),
              title: Text(
                l10n.educationAskHint,
                style: const TextStyle(fontSize: 14, color: JcColors.muted),
              ),
              trailing: const Icon(
                Icons.send_outlined,
                size: 18,
                color: JcColors.primary,
              ),
              onTap: () => _go(Routes.lessonComments(lesson.id)),
            ),
          ),
        ],
        if (lesson.done) ...[
          const SizedBox(height: 16),
          SizedBox(
            height: 44,
            child: OutlinedButton.icon(
              onPressed: () async {
                final lesson = await ref
                    .read(educationRepositoryProvider)
                    .markNotCompleted(widget.id);
                if (mounted) setState(() => _lesson = lesson);
              },
              icon: const Icon(Icons.undo, size: 16),
              label: Text(l10n.educationMarkNotCompleted),
              style: OutlinedButton.styleFrom(
                foregroundColor: JcColors.text,
                backgroundColor: Colors.white,
                side: const BorderSide(color: JcColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, size: 16),
    label: Text(label),
    style: OutlinedButton.styleFrom(
      foregroundColor: JcColors.text,
      backgroundColor: Colors.white,
      side: const BorderSide(color: JcColors.border),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}
