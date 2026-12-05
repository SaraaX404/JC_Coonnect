import 'package:material_ui/material_ui.dart';

/// A rounded tinted square holding an icon (lesson types, subjects).
class EducationIconBox extends StatelessWidget {
  const EducationIconBox({
    super.key,
    required this.icon,
    required this.colors,
    this.size = 44,
  });
  final IconData icon;

  /// Background and icon colour.
  final (Color, Color) colors;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: colors.$1,
      borderRadius: BorderRadius.circular(size >= 40 ? 10 : 8),
    ),
    child: Icon(icon, size: size / 2, color: colors.$2),
  );
}
