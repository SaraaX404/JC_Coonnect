import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// 8.6 "You're all set!" after the first subjects are saved.
class SubjectsSavedView extends StatelessWidget {
  const SubjectsSavedView({
    super.key,
    required this.count,
    required this.onDone,
  });
  final int count;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Spacer(),
            Container(
              width: 84,
              height: 84,
              decoration: const BoxDecoration(
                color: JcColors.tintGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_outline,
                size: 44,
                color: JcColors.green,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.educationSavedTitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.educationSavedMessage(count),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: JcColors.muted),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                onPressed: onDone,
                style: FilledButton.styleFrom(
                  backgroundColor: JcColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(l10n.educationGoToLessons),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
