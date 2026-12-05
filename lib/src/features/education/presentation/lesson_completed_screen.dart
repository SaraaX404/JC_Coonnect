import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_bottom_nav.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/presentation/lesson_actions.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_progress_bar.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/stat_tile.dart';
import 'package:material_ui/material_ui.dart';

/// 5.9: every part is done, so the lesson completed itself. Offers the next
/// lesson of the subject's term, sharing, or undoing the completion.
class LessonCompletedScreen extends ConsumerStatefulWidget {
  const LessonCompletedScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<LessonCompletedScreen> createState() =>
      _LessonCompletedScreenState();
}

class _LessonCompletedScreenState extends ConsumerState<LessonCompletedScreen> {
  Lesson? _lesson;
  List<Lesson> _term = const [];

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final repo = ref.read(educationRepositoryProvider);
    final lesson = await repo.lesson(widget.id);
    final all = await repo.lessons();
    if (!mounted) return;
    setState(() {
      _lesson = lesson;
      _term = all
          .where(
            (l) => l.subjectCode == lesson.subjectCode && l.term == lesson.term,
          )
          .toList();
    });
  }

  Future<void> _undo() async {
    await ref.read(educationRepositoryProvider).markNotCompleted(widget.id);
    if (mounted) context.pushReplacement(Routes.lesson(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lesson = _lesson;
    return JcScaffold(
      title: l10n.educationLessonCompletedTitle,
      showBack: false,
      background: const ColoredBox(color: JcColors.canvas),
      child: Column(
        children: [
          Expanded(
            child: lesson == null
                ? const Center(child: CircularProgressIndicator())
                : _body(lesson),
          ),
          const JcBottomNav(),
        ],
      ),
    );
  }

  Widget _body(Lesson lesson) {
    final l10n = context.l10n;
    final done = _term.where((l) => l.done).length;
    final next = _term.where((l) => !l.done).firstOrNull;
    final minutes = lesson.parts.fold(0, (sum, p) => sum + p.length);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: JcColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: JcColors.tintYellow,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.emoji_events_outlined,
                  size: 32,
                  color: JcColors.amber,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.educationLessonCompleted,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: JcColors.navyDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.educationLessonCompletedMessage(
                  lesson.parts.length,
                  lesson.title,
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: JcColors.muted),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: StatTile(
                      value: l10n.educationOutOf(
                        lesson.doneParts,
                        lesson.parts.length,
                      ),
                      caption: l10n.educationPartsDoneLabel,
                      center: true,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatTile(
                      value: l10n.educationMinutesShort(minutes),
                      caption: l10n.educationTimeSpent,
                      center: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              EducationProgressBar(_term.isEmpty ? 0 : done / _term.length),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.educationSubjectTerm(lesson.subject, lesson.term),
                      style: const TextStyle(
                        fontSize: 12,
                        color: JcColors.muted,
                      ),
                    ),
                  ),
                  Text(
                    l10n.educationTermProgress(
                      done,
                      _term.length,
                      _term.isEmpty ? 0 : (done * 100 / _term.length).round(),
                    ),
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
        if (next != null) ...[
          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: () => context.pushReplacement(Routes.lesson(next.id)),
              style: FilledButton.styleFrom(
                backgroundColor: JcColors.primary,
                shape: shape,
              ),
              child: Text(l10n.educationNextLesson(next.title)),
            ),
          ),
          const SizedBox(height: 8),
        ],
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: () => shareLesson(context, lesson),
            icon: const Icon(Icons.share_outlined, size: 18),
            label: Text(l10n.educationShareLesson),
            style: OutlinedButton.styleFrom(
              foregroundColor: JcColors.text,
              backgroundColor: Colors.white,
              side: const BorderSide(color: JcColors.border),
              shape: shape,
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: _undo,
          icon: const Icon(Icons.undo, size: 18),
          label: Text(l10n.educationUndoCompletion),
          style: TextButton.styleFrom(foregroundColor: JcColors.text),
        ),
      ],
    );
  }
}
