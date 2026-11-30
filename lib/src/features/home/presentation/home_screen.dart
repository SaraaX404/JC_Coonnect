import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/theme/jc_text_styles.dart';
import 'package:jc_connect_app/src/core/widgets/jc_bottom_nav.dart';
import 'package:jc_connect_app/src/features/home/data/mock_home.dart';
import 'package:jc_connect_app/src/features/home/presentation/widgets/home_story_card.dart';
import 'package:material_ui/material_ui.dart';

/// Where a signed-in member lands (Figma "Home - Student"): shortcuts to each
/// area, upcoming events and news.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Areas without a screen yet have no route.
    final tiles = [
      (l10n.homeTileEvents, 'events', Routes.events),
      (l10n.homeTileEducation, 'education', Routes.education),
      (l10n.homeTileAlumni, 'alumni', null),
      (l10n.homeTilePayments, 'payments', null),
      (l10n.homeTileDonations, 'donations', null),
      (l10n.homeTileMerchandise, 'merchandise', null),
    ];
    return Scaffold(
      backgroundColor: JcColors.canvas,
      body: Column(
        children: [
          const _Header(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 112 / 106,
                  children: [
                    for (final (label, art, route) in tiles)
                      _Tile(
                        label: label,
                        image: 'assets/illustrations/home_$art.png',
                        onTap: route == null ? null : () => context.push(route),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                _SectionHeader(
                  title: l10n.homeUpcomingEvents,
                  link: l10n.homeCalendarLink,
                  color: JcColors.navy,
                  onTap: () => context.push(Routes.calendar),
                ),
                const SizedBox(height: 12),
                for (final story in mockUpcomingEvents) ...[
                  HomeStoryCard(story: story),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 14),
                _SectionHeader(
                  title: l10n.homeLatestNews,
                  link: l10n.homeSeeAll,
                  color: JcColors.gold,
                ),
                const SizedBox(height: 12),
                for (final story in mockLatestNews) ...[
                  HomeStoryCard(story: story),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
          const JcBottomNav(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.paddingOf(context).top + 8,
        16,
        12,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: JcColors.border)),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: const [
                BoxShadow(color: JcColors.shadow, blurRadius: 4),
              ],
            ),
            child: const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(mockMemberAvatar),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        l10n.homeSchoolName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: JcTextStyles.brandFont,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.6,
                          color: JcColors.muted,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const CircleAvatar(
                      radius: 3,
                      backgroundColor: JcColors.gold,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.homeEstablished,
                      style: const TextStyle(
                        fontSize: 11,
                        color: JcColors.muted,
                      ),
                    ),
                  ],
                ),
                Text(
                  l10n.homeWelcome(mockMemberFirstName),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          _RoundButton(
            icon: Icons.calendar_month_outlined,
            tooltip: l10n.homeCalendarTooltip,
            onTap: () => context.push(Routes.calendar),
          ),
          const SizedBox(width: 8),
          _RoundButton(
            icon: Icons.notifications_none,
            tooltip: l10n.homeNotificationsTooltip,
            dot: true,
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.tooltip,
    this.onTap,
    this.dot = false,
  });
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  /// Something unread.
  final bool dot;

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      SizedBox.square(
        dimension: 38,
        child: IconButton.outlined(
          tooltip: tooltip,
          onPressed: onTap ?? () {},
          padding: EdgeInsets.zero,
          iconSize: 18,
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: JcColors.border),
          ),
          icon: Icon(icon, color: JcColors.muted),
        ),
      ),
      if (dot)
        const Positioned(
          right: 8,
          top: 8,
          child: CircleAvatar(radius: 3.5, backgroundColor: JcColors.error),
        ),
    ],
  );
}

class _Tile extends StatelessWidget {
  const _Tile({required this.label, required this.image, this.onTap});
  final String label;
  final String image;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(14),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 10),
        child: Column(
          children: [
            Expanded(child: Image.asset(image, fit: BoxFit.contain)),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    ),
  );
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.link,
    required this.color,
    this.onTap,
  });
  final String title;
  final String link;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 4,
        height: 16,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
      InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Text(
              link,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: JcColors.navy,
              ),
            ),
            const Icon(Icons.chevron_right, size: 16, color: JcColors.navy),
          ],
        ),
      ),
    ],
  );
}
