import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/core/widgets/jc_bottom_nav.dart';
import 'package:jc_connect_app/src/core/widgets/jc_chip.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_skeleton_box.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/exam.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/shared_lesson.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/choose_child_view.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_search_bar.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_section_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/exam_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/first_visit_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/grade_sheet.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_row.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/settings_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/subject_card.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/term_closed_card.dart';
import 'package:material_ui/material_ui.dart';

/// Education home (1.x, 2.3, 8.1, 8.7, 10.3). A guardian sees their
/// children instead (parent 1.1).
class EducationScreen extends ConsumerStatefulWidget {
  const EducationScreen({super.key});

  @override
  ConsumerState<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends ConsumerState<EducationScreen> {
  List<api.Child> _children = const [];
  api.MyEducation? _data;
  List<Lesson> _lessons = const [];
  List<Exam> _exams = const [];
  List<SharedLesson> _shared = const [];
  ApiException? _error;
  bool _loading = true;
  int? _term;

  /// The grade the student chose to look at; null shows their own.
  String? _viewGradeId;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final repo = ref.read(educationRepositoryProvider);
    try {
      final children = await repo.children();
      if (children.isNotEmpty) {
        if (mounted) {
          setState(() {
            _children = children;
            _loading = false;
          });
        }
        return;
      }
      final data = await repo.education();
      final lessons = await repo.lessons();
      final exams = await repo.exams();
      final shared = await repo.sharedWithMe();
      if (!mounted) return;
      setState(() {
        _data = data;
        _lessons = lessons;
        _exams = exams;
        _shared = shared;
        _term ??= currentTerm(data.terms, DateTime.now());
        _error = null;
        _loading = false;
      });
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _loading = false;
        });
      }
    }
  }

  Future<void> _retry() async {
    setState(() => _loading = true);
    await _load();
  }

  /// Opens [location] and refreshes on return (progress may have moved).
  Future<void> _open(String location) async {
    await context.push(location);
    if (mounted) await _load();
  }

  Future<void> _changeGrade() async {
    final data = _data!;
    final own = data.grade?.id;
    final before = _viewGradeId;
    final picked = await GradeSheet.show(context, data, before ?? own!);
    if (picked == null || !mounted) return;
    setState(() => _viewGradeId = picked == own ? null : picked);
    if (picked == own && before != null) {
      showToast(
        context,
        context.l10n.educationBackToGrade(data.grade!.name),
        kind: ToastKind.info,
        action: context.l10n.educationUndo,
        onAction: () => setState(() => _viewGradeId = before),
      );
    }
  }

  Future<void> _editSubjects() async {
    final previous = _data!.selectedSubjectIds;
    final changed = await context.push<bool>(Routes.educationMySubjects);
    if (!mounted) return;
    await _load();
    if (changed != true || !mounted) return;
    showToast(
      context,
      context.l10n.educationSubjectsUpdated(_data!.selectedSubjectIds.length),
      action: context.l10n.educationUndo,
      onAction: () async {
        await ref.read(educationRepositoryProvider).saveSubjects(previous);
        await _load();
      },
    );
  }

  @override
  Widget build(BuildContext context) => JcScaffold(
    title: context.l10n.educationTitle,
    background: const ColoredBox(color: JcColors.canvas),
    child: Column(
      children: [
        Expanded(child: _body()),
        const JcBottomNav(),
      ],
    ),
  );

  Widget _body() {
    final l10n = context.l10n;
    if (_loading) return const _Skeleton();
    if (_error != null) {
      return JcStateMessage(
        icon: Icons.wifi_off,
        title: l10n.educationLoadErrorTitle,
        message: l10n.educationLoadErrorMessage,
        action: l10n.systemTryAgain,
        actionIcon: Icons.refresh,
        onAction: _retry,
      );
    }
    if (_children.isNotEmpty) return ChooseChildView(children: _children);
    final data = _data!;
    if (data.selectedSubjectIds.isEmpty) {
      return FirstVisitCard(
        onSelect: () => _open(Routes.educationChooseSubjects),
      );
    }
    return _home(data);
  }

  Widget _home(api.MyEducation data) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final term = _term!;
    final termInfo = data.terms.where((t) => t.termNumber == term).firstOrNull;
    final ownGradeId = data.grade?.id;
    final gradeId = _viewGradeId ?? ownGradeId;
    final grade = data.grades.where((g) => g.id == gradeId).firstOrNull;
    final selected = data.selectedSubjectIds.toSet();
    final subjects = data.subjects
        .where(
          (s) =>
              gradeId == null ||
              s.gradeIds.contains(gradeId) &&
                  (selected.contains(s.id) ||
                      _viewGradeId != null &&
                          s.category == api.CategoryEnum.core),
        )
        .toList();
    final codes = {for (final s in subjects) s.code};
    final termLessons = _lessons
        .where((l) => l.term == term && codes.contains(l.subjectCode))
        .toList();
    final continuing = termLessons.where((l) => l.started).firstOrNull;
    final nextExam = _exams
        .where((e) => codes.contains(e.subjectCode) && e.endsAt.isAfter(now))
        .firstOrNull;
    final shared = [
      for (final s in _shared)
        if (_lessons.where((l) => l.id == s.lessonId).firstOrNull
            case final lesson?)
          (s, lesson),
    ];
    final open = termInfo == null || termOpen(termInfo, now);

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: [
        EducationSearchBar(
          onSearch: () => _open(Routes.educationSearch),
          onFilter: () => _open(Routes.educationSearchFilters),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            for (final t
                in data.terms.isEmpty
                    ? [1, 2, 3]
                    : data.terms.map((t) => t.termNumber))
              JcChip(
                label: l10n.educationTerm(t),
                selected: t == term,
                onTap: () => setState(() => _term = t),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (!open)
          TermClosedCard(
            term: term,
            opens: termStart(termInfo)!,
            onPrevious: term > 1
                ? () => setState(() => _term = term - 1)
                : null,
          )
        else ...[
          if (continuing != null) ...[
            EducationSectionHeader(l10n.educationContinueLearning),
            const SizedBox(height: 8),
            LessonRow(
              kind: continuing.kind,
              title: continuing.title,
              meta: l10n.educationContinueMeta(
                continuing.subject,
                lessonKindLabel(context, continuing.kind),
                lessonLength(context, continuing.kind, continuing.length),
              ),
              progress: continuing.progress,
              onTap: () => _open(Routes.lesson(continuing.id)),
            ),
            const SizedBox(height: 16),
          ],
          EducationSectionHeader(
            l10n.educationMySubjectsTerm(term),
            action: l10n.educationSubjectCount(subjects.length),
            onAction: _editSubjects,
          ),
          const SizedBox(height: 8),
          // Rows of two, as tall as their taller card, so long names and
          // large text never overflow a fixed grid cell.
          for (var i = 0; i < subjects.length; i += 2) ...[
            if (i > 0) const SizedBox(height: 10),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _subjectCard(subjects[i], i, termLessons)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: i + 1 < subjects.length
                        ? _subjectCard(subjects[i + 1], i + 1, termLessons)
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ],
          if (nextExam != null) ...[
            const SizedBox(height: 16),
            EducationSectionHeader(
              l10n.educationExams,
              action: l10n.educationViewTimetable,
              onAction: () => _open(Routes.educationExams()),
            ),
            const SizedBox(height: 8),
            ExamCard(
              exam: nextExam,
              onTap: () => _open(Routes.educationExams()),
            ),
          ],
          if (shared.isNotEmpty) ...[
            const SizedBox(height: 16),
            EducationSectionHeader(
              l10n.educationSharedWithMe,
              accent: JcColors.gold,
            ),
            const SizedBox(height: 8),
            for (final (share, lesson) in shared) ...[
              LessonRow(
                kind: lesson.kind,
                title: lesson.title,
                meta: l10n.educationSharedMeta(
                  lesson.subject,
                  lessonKindLabel(context, lesson.kind),
                  share.sharedBy,
                ),
                progress: lesson.progress,
                onTap: () => _open(Routes.lesson(lesson.id)),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ],
        const SizedBox(height: 16),
        EducationSectionHeader(l10n.educationSettings),
        const SizedBox(height: 8),
        SettingsCard(
          gradeDetail: grade == null
              ? l10n.educationNoGrade
              : l10n.educationGradeDetail(
                  grade.name,
                  _viewGradeId == null ? 'profile' : 'custom',
                ),
          subjectsDetail: l10n.educationSubjectCountPlain(selected.length),
          onGrade: data.grades.isEmpty || ownGradeId == null
              ? null
              : _changeGrade,
          onSubjects: _editSubjects,
        ),
      ],
    );
  }

  Widget _subjectCard(api.EducationSubject s, int i, List<Lesson> lessons) {
    final own = lessons.where((l) => l.subjectCode == s.code).toList();
    final done = own.where((l) => l.done).length;
    return SubjectCard(
      icon: subjectIcon(s.code),
      colors: subjectColors(i),
      name: s.name,
      core: s.category == api.CategoryEnum.core,
      lessons: own.length,
      done: done,
      progress: own.isEmpty
          ? 0
          : own.fold<double>(0, (sum, l) => sum + l.progress) / own.length,
      onTap: () => _open(Routes.educationSubject(s.id, term: _term)),
    );
  }
}

/// 1.3: grey blocks for search, chips and subject cards.
class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(12, 8, 12, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        JcSkeletonBox(width: double.infinity, height: 44, radius: 12),
        SizedBox(height: 12),
        JcSkeletonBox(width: double.infinity, height: 32, radius: 12),
        SizedBox(height: 12),
        Row(
          children: [
            JcSkeletonBox(width: 64, height: 36, radius: 18),
            SizedBox(width: 8),
            JcSkeletonBox(width: 64, height: 36, radius: 18),
            SizedBox(width: 8),
            JcSkeletonBox(width: 64, height: 36, radius: 18),
          ],
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: JcSkeletonBox(width: 0, height: 130, radius: 12)),
            SizedBox(width: 10),
            Expanded(child: JcSkeletonBox(width: 0, height: 130, radius: 12)),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: JcSkeletonBox(width: 0, height: 130, radius: 12)),
            SizedBox(width: 10),
            Expanded(child: JcSkeletonBox(width: 0, height: 130, radius: 12)),
          ],
        ),
      ],
    ),
  );
}
