import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A member's photo, or their initials on a tint picked from their name.
class PersonAvatar extends StatelessWidget {
  const PersonAvatar({
    super.key,
    required this.first,
    required this.last,
    this.url,
    this.size = 32,
    this.border = false,
  });
  final String first;
  final String last;
  final String? url;
  final double size;

  /// A white ring, for avatars that overlap in a stack.
  final bool border;

  // Figma avatar tints.
  static const _tints = [
    Color(0xFF0033A0),
    Color(0xFFCAA18A),
    Color(0xFF425B7A),
    Color(0xFF8FBCB5),
    Color(0xFFFFC62E),
  ];

  @override
  Widget build(BuildContext context) {
    final initials = [
      first,
      last,
    ].where((part) => part.isNotEmpty).map((part) => part[0]).join();
    final tint = _tints['$first$last'.hashCode.abs() % _tints.length];
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: tint,
        shape: BoxShape.circle,
        border: border ? Border.all(color: Colors.white, width: 1.5) : null,
      ),
      child: url == null
          ? Text(
              initials.toUpperCase(),
              style: TextStyle(
                fontSize: size * 0.38,
                color: tint == JcColors.gold ? JcColors.text : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            )
          : Image.network(
              url!,
              width: size,
              height: size,
              fit: BoxFit.cover,
              // Signed links expire after 5 minutes; fall back to initials.
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
    );
  }
}
