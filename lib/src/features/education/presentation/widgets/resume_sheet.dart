import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_icon_box.dart';
import 'package:material_ui/material_ui.dart';

/// 5.12 "Pick up where you left off?". Pops true to resume, false to start
/// over.
class ResumeSheet extends StatelessWidget {
  const ResumeSheet({
    super.key,
    required this.title,
    required this.at,
    required this.length,
  });
  final String title;

  /// "04:12" and "11:00".
  final String at;
  final String length;

  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String at,
    required String length,
  }) => showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => ResumeSheet(title: title, at: at, length: length),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.educationResumeTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const Divider(height: 24, color: JcColors.border),
            Row(
              children: [
                const EducationIconBox(
                  icon: Icons.play_arrow_outlined,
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
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        l10n.educationStoppedAt(at, length),
                        style: const TextStyle(
                          fontSize: 12,
                          color: JcColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(context, true),
                icon: const Icon(Icons.play_arrow_outlined),
                label: Text(l10n.educationResumeFrom(at)),
                style: FilledButton.styleFrom(
                  backgroundColor: JcColors.primary,
                  shape: shape,
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 48,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context, false),
                style: OutlinedButton.styleFrom(
                  foregroundColor: JcColors.text,
                  side: const BorderSide(color: JcColors.border),
                  shape: shape,
                ),
                child: Text(l10n.educationStartOver),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
