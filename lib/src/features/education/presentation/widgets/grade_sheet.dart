import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_chip.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_notice.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_sheet_header.dart';
import 'package:material_ui/material_ui.dart';

/// 2.1–2.5 "Grade & subjects": pick which grade's lessons to look at. Only
/// changes what the student sees; never the school record. Pops the chosen
/// grade id, or null on Cancel.
class GradeSheet extends StatefulWidget {
  const GradeSheet({super.key, required this.data, required this.gradeId});
  final api.MyEducation data;

  /// The grade shown now.
  final String gradeId;

  static Future<String?> show(
    BuildContext context,
    api.MyEducation data,
    String gradeId,
  ) => showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => GradeSheet(data: data, gradeId: gradeId),
  );

  @override
  State<GradeSheet> createState() => _GradeSheetState();
}

class _GradeSheetState extends State<GradeSheet> {
  late var _gradeId = widget.gradeId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = widget.data;
    final profile = data.grade;
    final grade = data.grades.firstWhere((g) => g.id == _gradeId);
    final ownGrade = profile?.id == _gradeId;
    final offered = data.subjects.where((s) => s.gradeIds.contains(_gradeId));
    final core = offered
        .where((s) => s.category == api.CategoryEnum.core)
        .map((s) => s.name);
    final mine = offered
        .where(
          (s) =>
              s.category != api.CategoryEnum.core &&
              data.selectedSubjectIds.contains(s.id),
        )
        .map((s) => s.name)
        .toList();
    const label = TextStyle(fontSize: 14, fontWeight: FontWeight.w500);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        EducationSheetHeader(title: l10n.educationGradeSheetTitle),
        Flexible(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(16),
            children: [
              if (profile != null)
                ownGrade
                    ? EducationNotice(
                        l10n.educationGradeAutoNotice(profile.name),
                        icon: Icons.auto_awesome_outlined,
                      )
                    : EducationNotice(
                        l10n.educationGradeCustomNotice(profile.name),
                        warning: true,
                      ),
              const SizedBox(height: 16),
              Text(l10n.commonGrade, style: label),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final g in data.grades)
                    JcChip(
                      label: g.name,
                      selected: g.id == _gradeId,
                      onTap: () => setState(() => _gradeId = g.id),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                l10n.educationSubjectsInGrade(
                  grade.name,
                  grade.level == api.LevelEnum.sixthForm ? 'sixth' : 'other',
                ),
                style: label,
              ),
              const SizedBox(height: 8),
              _Row(
                icon: Icons.lock_outline,
                title: l10n.educationCoreMandatory,
                detail: core.join(', '),
              ),
              const SizedBox(height: 8),
              _Row(
                icon: Icons.school_outlined,
                title: ownGrade
                    ? l10n.educationYourSubjectsCount(mine.length)
                    : l10n.educationYourSubjectsSelected,
                detail: ownGrade
                    ? mine.join(', ')
                    : l10n.educationYourSubjectsSelectedMessage,
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: _button,
                    child: Text(l10n.commonCancel),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context, _gradeId),
                    style: _button.copyWith(
                      backgroundColor: const WidgetStatePropertyAll(
                        JcColors.primary,
                      ),
                    ),
                    child: Text(l10n.commonSave),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

final _button = ButtonStyle(
  minimumSize: const WidgetStatePropertyAll(Size.fromHeight(48)),
  shape: WidgetStatePropertyAll(
    RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
);

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.title, required this.detail});
  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: JcColors.border),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: JcColors.track,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: JcColors.muted),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                detail,
                style: const TextStyle(fontSize: 12, color: JcColors.muted),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
