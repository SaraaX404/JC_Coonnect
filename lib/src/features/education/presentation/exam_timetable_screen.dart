import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_chip.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/core/widgets/jc_state_message.dart';
import 'package:jc_connect_app/src/features/education/data/education_repository.dart';
import 'package:jc_connect_app/src/features/education/domain/exam.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_section_header.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/exam_card.dart';
import 'package:material_ui/material_ui.dart';

/// Exam timetable (student 9.1, parent 5.1/5.2): the next exam, then a
/// term's sittings by day. [studentId] is a guardian's child.
class ExamTimetableScreen extends ConsumerStatefulWidget {
  const ExamTimetableScreen({super.key, this.studentId});
  final String? studentId;

  @override
  ConsumerState<ExamTimetableScreen> createState() =>
      _ExamTimetableScreenState();
}

class _ExamTimetableScreenState extends ConsumerState<ExamTimetableScreen> {
  List<Exam>? _exams;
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
      final data = await repo.education(studentId: widget.studentId);
      final exams = await repo.exams(studentId: widget.studentId);
      final ids = data.selectedSubjectIds.toSet();
      final codes = {
        for (final s in data.subjects)
          if (ids.contains(s.id)) s.code,
      };
      if (!mounted) return;
      setState(() {
        _exams = exams.where((e) => codes.contains(e.subjectCode)).toList()
          ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
        _term = currentTerm(data.terms, DateTime.now());
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final exams = _exams;
    return JcScaffold(
      title: l10n.educationExamTimetable,
      background: const ColoredBox(color: JcColors.canvas),
      child: _error != null
          ? JcStateMessage(
              icon: Icons.wifi_off,
              title: l10n.educationLoadErrorTitle,
              message: _error!.message(l10n),
            )
          : exams == null
          ? const Center(child: CircularProgressIndicator())
          : _body(exams),
    );
  }

  Widget _body(List<Exam> exams) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final term = _term!;
    final next = exams.where((e) => e.endsAt.isAfter(now)).firstOrNull;
    final inTerm = exams.where((e) => e.term == term).toList();
    final days = <DateTime, List<Exam>>{};
    for (final e in inTerm) {
      final at = e.startsAt.toLocal();
      (days[DateTime(at.year, at.month, at.day)] ??= []).add(e);
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: [
        if (next != null) ...[
          EducationSectionHeader(l10n.educationNextExam),
          const SizedBox(height: 8),
          ExamCard(exam: next),
          const SizedBox(height: 16),
        ],
        Wrap(
          spacing: 8,
          children: [
            for (final t in [1, 2, 3])
              JcChip(
                label: l10n.educationTermExams(t),
                selected: t == term,
                onTap: () => setState(() => _term = t),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (inTerm.isEmpty)
          JcStateMessage(
            icon: Icons.event_available_outlined,
            title: l10n.educationNoExamsTitle,
            message: l10n.educationNoExamsMessage(term),
          )
        else ...[
          if (inTerm.any((e) => !e.confirmed)) ...[
            EducationNotice(l10n.educationExamsTbc, warning: true),
            const SizedBox(height: 12),
          ],
          for (final MapEntry(key: day, value: list) in days.entries) ...[
            Text(
              dayDate(context, day),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: JcColors.navyDark,
              ),
            ),
            const SizedBox(height: 8),
            for (final e in list) ...[
              _ExamRow(exam: e),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 8),
          ],
        ],
      ],
    );
  }
}

class _ExamRow extends StatelessWidget {
  const _ExamRow({required this.exam});
  final Exam exam;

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
        Icon(subjectIcon(exam.subjectCode), size: 20, color: JcColors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                exam.confirmed
                    ? context.l10n.educationExamTimePlace(
                        examTimes(context, exam),
                        exam.place,
                      )
                    : context.l10n.educationTimeTbc,
                style: const TextStyle(fontSize: 12, color: JcColors.muted),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
