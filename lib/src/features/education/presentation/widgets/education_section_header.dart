import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Section Header": a 6×16 accent bar, the title and an optional
/// "See all ›" action.
class EducationSectionHeader extends StatelessWidget {
  const EducationSectionHeader(
    this.title, {
    super.key,
    this.action,
    this.onAction,
    this.accent = JcColors.navy,
  });
  final String title;
  final String? action;
  final VoidCallback? onAction;
  final Color accent;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 6,
        height: 16,
        decoration: BoxDecoration(
          color: accent,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
      if (action case final action?)
        InkWell(
          onTap: onAction,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  action,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: JcColors.navy,
                  ),
                ),
                const Icon(Icons.chevron_right, size: 14, color: JcColors.navy),
              ],
            ),
          ),
        ),
    ],
  );
}
