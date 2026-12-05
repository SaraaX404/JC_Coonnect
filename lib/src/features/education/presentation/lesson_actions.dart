import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/option_sheet.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/report_sheet.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/share_sheet.dart';
import 'package:material_ui/material_ui.dart';

enum _LessonOption { share, save, notCompleted, report }

/// Shares a lesson and confirms how many schoolmates got it (7.3).
Future<void> shareLesson(BuildContext context, Lesson lesson) async {
  final count = await ShareSheet.show(context, lesson.id);
  if (count != null && context.mounted) {
    showToast(context, context.l10n.educationShared(count));
  }
}

/// Saves or unsaves a lesson for later.
Future<Lesson> toggleSaved(
  BuildContext context,
  WidgetRef ref,
  Lesson lesson,
) async {
  final saved = await ref
      .read(educationRepositoryProvider)
      .setSaved(lesson.id, saved: !lesson.saved);
  if (context.mounted) {
    showToast(context, context.l10n.educationSavedToggle('${saved.saved}'));
  }
  return saved;
}

/// Asks what's wrong with a lesson and reports it.
Future<void> reportLesson(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final reason = await ReportSheet.show(
    context,
    title: l10n.educationReportProblem,
    reasons: const ['playback', 'wrong', 'other'],
  );
  if (reason == null || !context.mounted) return;
  await ref.read(educationRepositoryProvider).report(reason: reason);
  if (context.mounted) showToast(context, l10n.educationReported);
}

/// 3.6: long-press or "…" on a lesson.
Future<void> showLessonOptions(
  BuildContext context,
  WidgetRef ref,
  Lesson lesson,
) async {
  final l10n = context.l10n;
  final option = await OptionSheet.show<_LessonOption>(
    context,
    title: lesson.title,
    options: [
      (
        value: _LessonOption.share,
        icon: Icons.share_outlined,
        label: l10n.educationShareTitle,
        danger: false,
      ),
      (
        value: _LessonOption.save,
        icon: lesson.saved ? Icons.bookmark : Icons.bookmark_border,
        label: l10n.educationSaveForLater('${lesson.saved}'),
        danger: false,
      ),
      if (lesson.done)
        (
          value: _LessonOption.notCompleted,
          icon: Icons.undo,
          label: l10n.educationMarkNotCompleted,
          danger: false,
        ),
      (
        value: _LessonOption.report,
        icon: Icons.flag_outlined,
        label: l10n.educationReportProblem,
        danger: true,
      ),
    ],
  );
  if (option == null || !context.mounted) return;
  switch (option) {
    case _LessonOption.share:
      await shareLesson(context, lesson);
    case _LessonOption.save:
      await toggleSaved(context, ref, lesson);
    case _LessonOption.notCompleted:
      await ref.read(educationRepositoryProvider).markNotCompleted(lesson.id);
    case _LessonOption.report:
      await reportLesson(context, ref);
  }
}
