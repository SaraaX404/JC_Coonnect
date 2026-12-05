import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

enum StatTone { neutral, brand, success }

/// Figma "Stat Tile": an optional label, a big value and a caption on a
/// soft tint (parent overview, lesson completed).
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.value,
    this.label,
    this.caption,
    this.tone = StatTone.neutral,
    this.center = false,
  });
  final String value;
  final String? label;
  final String? caption;
  final StatTone tone;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final (background, valueColor, captionColor) = switch (tone) {
      StatTone.neutral => (JcColors.tintBlue, JcColors.text, JcColors.muted),
      StatTone.brand => (JcColors.tintBlue, JcColors.primary, JcColors.muted),
      StatTone.success => (
        JcColors.tintGreen,
        JcColors.greenDark,
        JcColors.greenBright,
      ),
    };
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: center
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          if (label != null)
            Text(
              label!,
              style: const TextStyle(fontSize: 12, color: JcColors.muted),
            ),
          Text(
            value,
            style: TextStyle(
              fontSize: center ? 18 : 24,
              height: 1.33,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
          if (caption != null)
            Text(
              caption!,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: captionColor,
              ),
            ),
        ],
      ),
    );
  }
}
