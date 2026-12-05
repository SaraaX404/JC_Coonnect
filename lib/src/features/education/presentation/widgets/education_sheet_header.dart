import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Sheet Header": drag handle, title, a round close button and a
/// divider.
class EducationSheetHeader extends StatelessWidget {
  const EducationSheetHeader({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const SizedBox(height: 8),
      Container(
        width: 36,
        height: 4,
        decoration: BoxDecoration(
          color: JcColors.border,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.55,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              tooltip: context.l10n.commonClose,
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close, size: 18),
              style: IconButton.styleFrom(backgroundColor: JcColors.track),
            ),
          ],
        ),
      ),
      const Divider(height: 1, color: JcColors.border),
    ],
  );
}
