import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Grey placeholders while the first page loads (1.8 cards, 4.5 rows).
class EventSkeleton extends StatelessWidget {
  const EventSkeleton({super.key, this.rows = false});

  /// Participant rows instead of event cards.
  final bool rows;

  @override
  Widget build(BuildContext context) => ListView.separated(
    physics: const NeverScrollableScrollPhysics(),
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 32),
    itemCount: rows ? 9 : 3,
    separatorBuilder: (_, _) => SizedBox(height: rows ? 18 : 16),
    itemBuilder: (_, _) => rows ? const _Row() : const _Card(),
  );
}

class _Box extends StatelessWidget {
  const _Box({required this.width, required this.height, this.radius = 6});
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

class _Card extends StatelessWidget {
  const _Card();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: JcColors.border),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Box(width: 56, height: 64, radius: 8),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Box(width: 80, height: 12),
                  SizedBox(height: 10),
                  _Box(width: double.infinity, height: 16),
                  SizedBox(height: 10),
                  _Box(width: 140, height: 12),
                  SizedBox(height: 8),
                  _Box(width: 160, height: 12),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        Row(
          children: [
            _Box(width: 90, height: 24, radius: 12),
            Spacer(),
            _Box(width: 84, height: 30, radius: 15),
          ],
        ),
      ],
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row();

  @override
  Widget build(BuildContext context) => const Row(
    children: [
      _Box(width: 28, height: 28, radius: 14),
      SizedBox(width: 12),
      _Box(width: 140, height: 12),
    ],
  );
}
