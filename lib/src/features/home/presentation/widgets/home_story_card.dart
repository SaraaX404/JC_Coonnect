import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/home/domain/home_story.dart';
import 'package:material_ui/material_ui.dart';

/// An upcoming event or news item: picture on the left, tag, title, one line
/// of detail and the place and time.
class HomeStoryCard extends StatelessWidget {
  const HomeStoryCard({super.key, required this.story});
  final HomeStory story;

  @override
  Widget build(BuildContext context) {
    final eventId = story.eventId;
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: JcColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: eventId == null
            ? null
            : () => context.push(Routes.event(eventId)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox.square(
                  dimension: 76,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(story.image, fit: BoxFit.cover),
                      if (story.badge case final badge?)
                        Positioned(
                          right: 4,
                          bottom: 4,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: JcColors.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              badge,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: story.gold
                            ? JcColors.softYellow
                            : JcColors.pillBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        story.tag,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          // Figma's dark gold on the yellow tag.
                          color: story.gold
                              ? const Color(0xFF8A6A00)
                              : JcColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      story.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      story.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: JcColors.muted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      story.meta,
                      style: TextStyle(
                        fontSize: 10,
                        color: JcColors.muted.withAlpha(170),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
