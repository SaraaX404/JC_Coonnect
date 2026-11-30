import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/person_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// A person in an avatar stack.
typedef StackPerson = ({String first, String last, String? url});

/// Up to three overlapping avatars, then a gold "+N" for the rest of
/// [total].
class AvatarStack extends StatelessWidget {
  const AvatarStack({
    super.key,
    required this.people,
    required this.total,
    this.size = 22,
  });
  final List<StackPerson> people;
  final int total;
  final double size;

  @override
  Widget build(BuildContext context) {
    final shown = people.take(3).toList();
    final rest = total - shown.length;
    final step = size * 0.65;
    final count = shown.length + (rest > 0 ? 1 : 0);
    if (count == 0) return const SizedBox.shrink();
    return SizedBox(
      width: size + step * (count - 1),
      height: size,
      child: Stack(
        children: [
          for (final (i, person) in shown.indexed)
            Positioned(
              left: step * i,
              child: PersonAvatar(
                first: person.first,
                last: person.last,
                url: person.url,
                size: size,
                border: true,
              ),
            ),
          if (rest > 0)
            Positioned(
              left: step * shown.length,
              child: Container(
                width: size,
                height: size,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC62E),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: FittedBox(
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Text(
                      '+$rest',
                      style: const TextStyle(
                        fontSize: 8,
                        color: JcColors.text,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
