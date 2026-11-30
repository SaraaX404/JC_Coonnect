import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_nav_item.dart';
import 'package:material_ui/material_ui.dart';

/// The app's bottom bar. Home is the hub every tab screen sits under; Feed,
/// Chat, Sport and Profile have no screens yet.
class JcBottomNav extends StatelessWidget {
  const JcBottomNav({super.key});

  @override
  Widget build(BuildContext context) => Container(
    height: 66,
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(top: BorderSide(color: JcColors.border)),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        JcNavItem(icon: Icons.rss_feed_outlined, label: context.l10n.navFeed),
        JcNavItem(icon: Icons.chat_bubble_outline, label: context.l10n.navChat),
        JcNavItem(
          icon: Icons.home_filled,
          label: context.l10n.navHome,
          selected: true,
          onTap: () => context.go(Routes.home),
        ),
        JcNavItem(
          icon: Icons.emoji_events_outlined,
          label: context.l10n.navSport,
        ),
        JcNavItem(icon: Icons.person_outline, label: context.l10n.navProfile),
      ],
    ),
  );
}
