import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_icon_box.dart';
import 'package:material_ui/material_ui.dart';

/// A term's collapsible heading on the subject page: calendar icon,
/// "Term 1", "8 of 12 lessons completed" and a chevron.
class TermHeader extends StatelessWidget {
  const TermHeader({
    super.key,
    required this.title,
    required this.detail,
    required this.expanded,
    required this.onTap,
  });
  final String title;
  final String detail;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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
                  title,
                  style: const TextStyle(
                    fontSize: 16,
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
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: JcColors.track,
              shape: BoxShape.circle,
            ),
            child: Icon(
              expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              size: 20,
            ),
          ),
        ],
      ),
    ),
  );
}
