import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// One grey placeholder block of a loading skeleton.
class JcSkeletonBox extends StatelessWidget {
  const JcSkeletonBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 6,
  });
  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: JcColors.track,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}
