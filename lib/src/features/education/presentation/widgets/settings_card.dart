import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Education home "Settings": Grade (Change) and My subjects (Edit).
class SettingsCard extends StatelessWidget {
  const SettingsCard({
    super.key,
    required this.gradeDetail,
    required this.subjectsDetail,
    required this.onGrade,
    required this.onSubjects,
  });
  final String gradeDetail;
  final String subjectsDetail;
  final VoidCallback? onGrade;
  final VoidCallback onSubjects;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: JcColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _Row(
            icon: Icons.school_outlined,
            title: l10n.educationGradeSetting,
            detail: gradeDetail,
            action: l10n.educationChange,
            onTap: onGrade,
          ),
          const Divider(height: 1, color: JcColors.border),
          _Row(
            icon: Icons.menu_book_outlined,
            title: l10n.educationMySubjects,
            detail: subjectsDetail,
            action: l10n.commonEdit,
            onTap: onSubjects,
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.title,
    required this.detail,
    required this.action,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String detail;
  final String action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: JcColors.tintBlue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: JcColors.primary),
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
        if (onTap != null)
          OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 32),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              foregroundColor: JcColors.text,
              side: const BorderSide(color: JcColors.border),
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(action),
          ),
      ],
    ),
  );
}
