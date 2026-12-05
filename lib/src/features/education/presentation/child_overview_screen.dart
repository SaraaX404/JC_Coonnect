import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_chip.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/core/utils/time_ago.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/exam.dart';
import 'package:jc_connect_app/src/features/education/domain/learning_usage.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/child_row.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_progress_bar.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_section_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_sheet_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/exam_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/stat_tile.dart';
import 'package:material_ui/material_ui.dart';

/// A guardian's read-only view of one child's learning (parent 2.1–2.4):
/// progress, time spent, subjects and exams.
class ChildOverviewScreen extends ConsumerStatefulWidget {
  const ChildOverviewScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<ChildOverviewScreen> createState() =>
      _ChildOverviewScreenState();
}

class _ChildOverviewScreenState extends ConsumerState<ChildOverviewScreen> {
  List<api.Child> _children = const [];
  api.MyEducation? _data;
  List<Lesson> _lessons = const [];
  List<Exam> _exams = const [];
  LearningUsage? _usage;
  ApiException? _error;
  int? _term;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final repo = ref.read(educationRepositoryProvider);
    try {
      final children = await repo.children();
      final data = await repo.education(studentId: widget.id);
      final lessons = await repo.lessons();
      final exams = await repo.exams(studentId: widget.id);
      final usage = await repo.usage(widget.id);
      if (!mounted) return;
      setState(() {
        _children = children;
        _data = data;
        _lessons = lessons;
        _exams = exams;
        _usage = usage;
        _term ??= currentTerm(data.terms, DateTime.now());
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _switch() async {
    final id = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) =>
          _SwitchChildSheet(children: _children, current: widget.id),
    );
    if (id != null && id != widget.id && mounted) {
      context.pushReplacement(Routes.educationChild(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = _data;
    return JcScaffold(
      title: l10n.educationTitle,
      background: const ColoredBox(color: JcColors.canvas),
      child: _error != null
          ? JcStateMessage(
              icon: Icons.wifi_off,
              title: l10n.educationLoadErrorTitle,
              message: _error!.message(l10n),
            )
          : data == null
          ? const Center(child: CircularProgressIndicator())
          : _body(data),
    );
  }

  Widget _body(api.MyEducation data) {
    final l10n = context.l10n;
    final child = _children.where((c) => c.id == widget.id).firstOrNull;
    final ids = data.selectedSubjectIds.toSet();
    final subjects = data.subjects.where((s) => ids.contains(s.id)).toList();
    final codes = {for (final s in subjects) s.code};
    final term = _term!;
    final lessons = _lessons
        .where((l) => l.term == term && codes.contains(l.subjectCode))
        .toList();
    final done = lessons.where((l) => l.done).length;
    final progress = lessons.isEmpty
        ? 0.0
        : lessons.fold<double>(0, (sum, l) => sum + l.progress) /
              lessons.length;
    final now = DateTime.now();
    final nextExam = _exams
        .where((e) => codes.contains(e.subjectCode) && e.endsAt.isAfter(now))
        .firstOrNull;
    final usage = _usage!;
    const card = BoxDecoration(
      color: Colors.white,
      border: Border.fromBorderSide(BorderSide(color: JcColors.border)),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: [
        if (child != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: card,
            child: ChildRow(
              child: child,
              meta: l10n.educationLastActive(
                child.grade ?? '',
                timeAgo(context, usage.lastActive),
              ),
              trailing: _children.length > 1
                  ? TextButton(
                      onPressed: _switch,
                      child: Text(l10n.educationSwitch),
                    )
                  : null,
            ),
          ),
        const SizedBox(height: 8),
        EducationNotice(
          l10n.educationReadOnly,
          icon: Icons.visibility_outlined,
        ),
        const SizedBox(height: 12),
        if (subjects.isEmpty)
          JcStateMessage(
            icon: Icons.menu_book_outlined,
            title: l10n.educationChildNoSubjectsTitle,
            message: l10n.educationChildNoSubjects(child?.name ?? ''),
          )
        else ...[
          Wrap(
            spacing: 8,
            children: [
              for (final t in [1, 2, 3])
                JcChip(
                  label: l10n.educationTerm(t),
                  selected: t == term,
                  onTap: () => setState(() => _term = t),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  label: l10n.educationOverallProgress,
                  value: '${(progress * 100).round()}%',
                  tone: StatTone.brand,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatTile(
                  label: l10n.educationLessonsDoneLabel,
                  value: l10n.educationOutOf(done, lessons.length),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  label: l10n.educationTimeThisWeek,
                  value: minutesLabel(context, usage.minutesThisWeek),
                  caption: l10n.educationVsLastWeek(usage.minutesVsLastWeek),
                  tone: StatTone.success,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatTile(
                  label: l10n.educationActiveDays,
                  value: l10n.educationOutOf(usage.activeDays, 7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          EducationSectionHeader(l10n.educationSubjectProgress),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: card,
            child: Column(
              children: [
                for (final s in subjects)
                  _SubjectProgress(
                    name: s.name,
                    lessons: lessons
                        .where((l) => l.subjectCode == s.code)
                        .toList(),
                  ),
              ],
            ),
          ),
          if (nextExam != null) ...[
            const SizedBox(height: 16),
            EducationSectionHeader(
              l10n.educationExams,
              action: l10n.educationViewTimetable,
              onAction: () => context.push(Routes.educationExams(widget.id)),
            ),
            const SizedBox(height: 8),
            ExamCard(
              exam: nextExam,
              onTap: () => context.push(Routes.educationExams(widget.id)),
            ),
          ],
        ],
      ],
    );
  }
}

class _SubjectProgress extends StatelessWidget {
  const _SubjectProgress({required this.name, required this.lessons});
  final String name;
  final List<Lesson> lessons;

  @override
  Widget build(BuildContext context) {
    final done = lessons.where((l) => l.done).length;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                context.l10n.educationLessonsOf(done, lessons.length),
                style: const TextStyle(fontSize: 12, color: JcColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 6),
          EducationProgressBar(lessons.isEmpty ? 0 : done / lessons.length),
        ],
      ),
    );
  }
}

/// Parent 2.2: pick another child.
class _SwitchChildSheet extends StatelessWidget {
  const _SwitchChildSheet({required this.children, required this.current});
  final List<api.Child> children;
  final String current;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        EducationSheetHeader(title: context.l10n.educationSwitchChild),
        for (final c in children)
          InkWell(
            onTap: () => Navigator.pop(context, c.id),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ChildRow(
                child: c,
                trailing: c.id == current
                    ? const Icon(Icons.check, color: JcColors.primary)
                    : null,
              ),
            ),
          ),
      ],
    ),
  );
}
