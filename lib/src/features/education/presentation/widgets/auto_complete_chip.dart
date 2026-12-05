import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// "✦ Auto-completes at 90% · 38% watched", or a green "Completed".
class AutoCompleteChip extends StatelessWidget {
  const AutoCompleteChip(this.label, {super.key, this.done = false});
  final String label;
  final bool done;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: JcColors.tintGreen,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            done ? Icons.check_circle_outline : Icons.auto_awesome,
            size: 12,
            color: JcColors.green,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: JcColors.greenDark,
            ),
          ),
        ],
      ),
    ),
  );
}
