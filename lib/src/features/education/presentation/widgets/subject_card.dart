import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_icon_box.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_progress_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Subject Card" on Education home: icon, name, "Core · 12 lessons",
/// a progress track and "8 of 12 done   70%".
class SubjectCard extends StatelessWidget {
  const SubjectCard({
    super.key,
    required this.icon,
    required this.colors,
    required this.name,
    required this.core,
    required this.lessons,
    required this.done,
    required this.progress,
    this.onTap,
  });
  final IconData icon;
  final (Color, Color) colors;
  final String name;
  final bool core;
  final int lessons;
  final int done;
  final double progress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const small = TextStyle(fontSize: 12, height: 1.33, color: JcColors.muted);
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: JcColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EducationIconBox(icon: icon, colors: colors, size: 40),
              const SizedBox(height: 10),
              Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.43,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                l10n.educationSubjectMeta(core ? 'core' : 'elective', lessons),
                style: small,
              ),
              const Spacer(),
              const SizedBox(height: 12),
              EducationProgressBar(progress),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.educationDoneOf(done, lessons),
                      style: small,
                    ),
                  ),
                  Text(
                    '${(progress * 100).round()}%',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
