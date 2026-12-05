import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Badge" and comment "Tag": a small rounded label, optionally with
/// a leading icon ("Term 1 exam", "Answered by teacher", "Grade 10").
class EducationTag extends StatelessWidget {
  const EducationTag(
    this.label, {
    super.key,
    this.background = JcColors.track,
    this.foreground = JcColors.text,
    this.icon,
    this.bold = true,
  });
  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;
  final bool bold;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 12, color: foreground),
          const SizedBox(width: 4),
        ],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              height: 1.33,
              color: foreground,
              fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}
