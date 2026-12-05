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
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/data/mock_education.dart';
import 'package:jc_connect_app/src/features/education/domain/exam.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/lesson_actions.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_icon_box.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_progress_bar.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_section_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_tag.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/lesson_row.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/term_header.dart';
import 'package:material_ui/material_ui.dart';

enum _Tab { lessons, about, exams }

/// One subject (3.x): lessons grouped by term with a type filter, the
/// About tab (description, exam board, grades) and its exams.
class SubjectScreen extends ConsumerStatefulWidget {
  const SubjectScreen({super.key, required this.id, this.term});
  final String id;

  /// The term opened first; the current one by default.
  final int? term;

  @override
  ConsumerState<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends ConsumerState<SubjectScreen> {
  api.MyEducation? _data;
  List<Lesson> _lessons = const [];
  List<Exam> _exams = const [];
  ApiException? _error;
  var _tab = _Tab.lessons;
  LessonKind? _kind;
  final _open = <int>{};

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final repo = ref.read(educationRepositoryProvider);
    try {
      final data = await repo.education();
      final lessons = await repo.lessons();
      final exams = await repo.exams();
      if (!mounted) return;
      setState(() {
        _data = data;
        _lessons = lessons;
        _exams = exams;
        _error = null;
        if (_open.isEmpty) {
          _open.add(widget.term ?? currentTerm(data.terms, DateTime.now()));
        }
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _openLesson(Lesson lesson) async {
    await context.push(Routes.lesson(lesson.id));
    if (mounted) await _load();
  }

  Future<void> _options(Lesson lesson) async {
    await showLessonOptions(context, ref, lesson);
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final subject = _data?.subjects.where((s) => s.id == widget.id).firstOrNull;
    return JcScaffold(
      title: subject?.name ?? '',
      background: const ColoredBox(color: JcColors.canvas),
      child: Column(
        children: [
          Expanded(
            child: _error != null
                ? JcStateMessage(
                    icon: Icons.wifi_off,
                    title: l10n.educationLoadErrorTitle,
                    message: _error!.message(l10n),
                    action: l10n.systemTryAgain,
                    onAction: _load,
                  )
                : _data == null
                ? const Center(child: CircularProgressIndicator())
                : subject == null
                ? JcStateMessage(
                    icon: Icons.search_off,
                    title: l10n.educationSubjectMissing,
                    message: l10n.educationSubjectMissingMessage,
                  )
                : _body(_data!, subject),
          ),
          const JcBottomNav(),
        ],
      ),
    );
  }

  Widget _body(api.MyEducation data, api.EducationSubject subject) {
    final l10n = context.l10n;
    final lessons = _lessons
        .where((l) => l.subjectCode == subject.code)
        .toList();
    final teacher = mockTeachers[subject.code] ?? '';
    final core = subject.category == api.CategoryEnum.core;
    final done = lessons.where((l) => l.done).length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final tab in _Tab.values)
              JcChip(
                label: l10n.educationSubjectTab(tab.name),
                selected: _tab == tab,
                onTap: () => setState(() => _tab = tab),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (_tab == _Tab.lessons) ...[
          _Header(
            subject: subject,
            meta: l10n.educationSubjectHeaderMeta(
              teacher,
              data.grade?.name ?? '',
              core ? 'core' : 'elective',
            ),
            done: done,
            total: lessons.length,
          ),
          const SizedBox(height: 12),
          if (lessons.isEmpty)
            _NoLessons(
              teacher: teacher,
              term: currentTerm(data.terms, DateTime.now()),
              code: subject.code,
            )
          else ...[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final kind in [null, ...LessonKind.values]) ...[
                    JcChip(
                      label: kind == null
                          ? l10n.educationAll
                          : l10n.educationKindPlural(kind.name),
                      selected: _kind == kind,
                      onTap: () => setState(() => _kind = kind),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            for (final term in _terms(data)) ..._term(data, term, lessons),
          ],
        ],
        if (_tab == _Tab.about) ..._about(data, subject, core),
        if (_tab == _Tab.exams) ..._examList(subject),
      ],
    );
  }

  List<int> _terms(api.MyEducation data) => data.terms.isEmpty
      ? const [1, 2, 3]
      : [for (final t in data.terms) t.termNumber];

  List<Widget> _term(api.MyEducation data, int term, List<Lesson> all) {
    final l10n = context.l10n;
    final info = data.terms.where((t) => t.termNumber == term).firstOrNull;
    final opens = info == null ? null : termStart(info);
    final open = info == null || termOpen(info, DateTime.now());
    final lessons = all.where((l) => l.term == term).toList();
    final shown = lessons
        .where((l) => _kind == null || l.kind == _kind)
        .toList();
    final expanded = _open.contains(term);
    return [
      TermHeader(
        title: _kind == null
            ? l10n.educationTerm(term)
            : l10n.educationTermKindCount(
                term,
                shown.length,
                lessonKindLabel(context, _kind!),
              ),
        detail: open
            ? l10n.educationLessonsCompleted(
                shown.where((l) => l.done).length,
                shown.length,
              )
            : l10n.educationTermOpens(
                lessons.length,
                opens == null ? '' : shortDate(context, opens),
              ),
        expanded: expanded,
        onTap: () => setState(
          () => expanded ? _open.remove(term) : _open.add(term),
        ),
      ),
      if (expanded && !open && opens != null) ...[
        _Locked(
          text: l10n.educationTermLocked(term, longDate(context, opens)),
        ),
        const SizedBox(height: 8),
      ],
      if (expanded && open)
        for (final lesson in shown) ...[
          LessonRow(
            kind: lesson.kind,
            title: lesson.title,
            meta: lesson.started
                ? l10n.educationMeta(
                    lessonKindLabel(context, lesson.kind),
                    l10n.educationMinutesLeft(
                      (lesson.length * (1 - lesson.progress)).ceil(),
                    ),
                  )
                : lessonMeta(context, lesson),
            progress: lesson.progress,
            onTap: () => _openLesson(lesson),
            onLongPress: () => _options(lesson),
          ),
          const SizedBox(height: 8),
        ],
      const SizedBox(height: 4),
    ];
  }

  List<Widget> _about(
    api.MyEducation data,
    api.EducationSubject subject,
    bool core,
  ) {
    final l10n = context.l10n;
    final grades = data.grades.where((g) => subject.gradeIds.contains(g.id));
    return [
      Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          EducationTag(
            l10n.educationCategoryTag(core ? 'core' : 'elective'),
            background: JcColors.tintBlue,
            foreground: JcColors.primary,
          ),
          if (subject.examBoard.isNotEmpty) EducationTag(subject.examBoard),
          if (grades.isNotEmpty)
            EducationTag(
              grades.length == 1
                  ? grades.first.name
                  : l10n.educationGradeRange(
                      grades.first.name,
                      grades.last.name,
                    ),
            ),
        ],
      ),
      const SizedBox(height: 12),
      Text(
        l10n.educationAboutSubject,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: JcColors.navyDark,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        subject.description.isEmpty
            ? l10n.educationNoDescription
            : subject.description,
        style: const TextStyle(fontSize: 14, color: JcColors.muted),
      ),
      const SizedBox(height: 16),
      ..._examList(subject),
    ];
  }

  List<Widget> _examList(api.EducationSubject subject) {
    final l10n = context.l10n;
    final exams = _exams.where((e) => e.subjectCode == subject.code);
    return [
      EducationSectionHeader(l10n.educationExams),
      const SizedBox(height: 8),
      if (exams.isEmpty)
        Text(
          l10n.educationNoExams,
          style: const TextStyle(fontSize: 14, color: JcColors.muted),
        ),
      for (final exam in exams) ...[
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const EducationIconBox(
                icon: Icons.calendar_today_outlined,
                colors: (JcColors.tintBlue, JcColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.educationTermExam(exam.term),
                      style: const TextStyle(
                        fontSize: 12,
                        color: JcColors.muted,
                      ),
                    ),
                    Text(
                      exam.confirmed
                          ? l10n.educationExamDateTime(
                              shortDate(context, exam.startsAt),
                              TimeOfDay.fromDateTime(
                                exam.startsAt,
                              ).format(context),
                            )
                          : l10n.educationExamUnconfirmed(
                              shortDate(context, exam.startsAt),
                            ),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    ];
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.subject,
    required this.meta,
    required this.done,
    required this.total,
  });
  final api.EducationSubject subject;
  final String meta;
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : (done * 100 / total).round();
    const small = TextStyle(fontSize: 12, color: JcColors.muted);
    return Container(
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
              EducationIconBox(
                icon: subjectIcon(subject.code),
                colors: (JcColors.tintBlue, JcColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: JcColors.navyDark,
                      ),
                    ),
                    Text(meta, style: small),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          EducationProgressBar(total == 0 ? 0 : done / total),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.educationLessonsCompleted(done, total),
                  style: small,
                ),
              ),
              Text(
                '$percent%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Locked extends StatelessWidget {
  const _Locked({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: JcColors.border),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        const Icon(Icons.lock_outline, size: 16, color: JcColors.muted),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, color: JcColors.muted),
          ),
        ),
      ],
    ),
  );
}

/// 3.5: the teacher hasn't published lessons; "Notify me" asks to be told.
class _NoLessons extends ConsumerWidget {
  const _NoLessons({
    required this.teacher,
    required this.term,
    required this.code,
  });
  final String teacher;
  final int term;
  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return JcStateMessage(
      icon: Icons.menu_book_outlined,
      title: l10n.educationNoLessonsTitle,
      message: l10n.educationNoLessonsMessage(teacher, term),
      action: l10n.educationNotifyMe,
      actionIcon: Icons.notifications_none,
      filledAction: false,
      onAction: () async {
        await ref.read(educationRepositoryProvider).notifyMe(code, term);
        if (context.mounted) {
          showToast(context, l10n.educationNotifyMeDone, kind: ToastKind.info);
        }
      },
    );
  }
}
