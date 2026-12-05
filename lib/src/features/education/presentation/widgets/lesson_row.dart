import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_icon_box.dart';
import 'package:jc_connect_app/src/features/education/presentation/widgets/education_progress_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Lesson Row": type icon, title and meta; then a green check when
/// done, a progress bar and percent while started, otherwise a chevron (or
/// a lock while [locked]). Used for lessons, lesson parts and search hits.
class LessonRow extends StatelessWidget {
  const LessonRow({
    super.key,
    required this.kind,
    required this.title,
    required this.meta,
    required this.progress,
    this.onTap,
    this.onLongPress,
    this.locked = false,
  });
  final LessonKind kind;
  final String title;
  final String meta;

  /// 0 to 1; 1 is done.
  final double progress;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final done = progress >= 1;
    final started = progress > 0 && !done;
    final colors = done && kind == LessonKind.article
        ? (JcColors.track, JcColors.text)
        : lessonKindColors(kind);
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: JcColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: locked ? null : onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              EducationIconBox(icon: lessonKindIcon(kind), colors: colors),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.43,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      meta,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.33,
                        color: JcColors.muted,
                      ),
                    ),
                    if (started) ...[
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 140,
                        child: EducationProgressBar(progress, height: 4),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              if (locked)
                const Icon(Icons.lock_outline, size: 18, color: JcColors.muted)
              else if (done)
                const Icon(
                  Icons.check_circle_outline,
                  size: 22,
                  color: JcColors.green,
                )
              else if (started)
                Text(
                  '${(progress * 100).round()}%',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: JcColors.primary,
                  ),
                )
              else
                const Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: JcColors.muted,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
