import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A soft blue info box, or a yellow one when [warning] ("You're choosing a
/// different grade…", "You're offline…").
class EducationNotice extends StatelessWidget {
  const EducationNotice(
    this.text, {
    super.key,
    this.icon,
    this.warning = false,
  });
  final String text;
  final IconData? icon;
  final bool warning;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: warning ? JcColors.tintYellow : JcColors.tintBlue,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon ?? (warning ? Icons.error_outline : Icons.info_outline),
          size: 14,
          color: warning ? JcColors.amber : JcColors.primary,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, height: 1.33),
          ),
        ),
      ],
    ),
  );
}
