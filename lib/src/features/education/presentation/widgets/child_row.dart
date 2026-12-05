import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/education/presentation/education_format.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Student Row": initials, name and grade, then [trailing].
class ChildRow extends StatelessWidget {
  const ChildRow({
    super.key,
    required this.child,
    this.trailing,
    this.meta,
  });
  final api.Child child;
  final Widget? trailing;

  /// Defaults to the child's grade.
  final String? meta;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: JcColors.track,
          child: Text(
            initialsOf(child.name),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: JcColors.navyDark,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                child.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if ((meta ?? child.grade) case final meta?)
                Text(
                  meta,
                  style: const TextStyle(fontSize: 12, color: JcColors.muted),
                ),
            ],
          ),
        ),
        ?trailing,
      ],
    ),
  );
}
