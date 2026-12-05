import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A thin rounded progress track.
class EducationProgressBar extends StatelessWidget {
  const EducationProgressBar(
    this.value, {
    super.key,
    this.height = 6,
    this.color = JcColors.primary,
  });
  final double value;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) => LinearProgressIndicator(
    value: value,
    minHeight: height,
    color: color,
    backgroundColor: JcColors.track,
    borderRadius: BorderRadius.circular(height),
  );
}
