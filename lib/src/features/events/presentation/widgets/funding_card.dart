import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_panel.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/avatar_stack.dart';
import 'package:material_ui/material_ui.dart';

/// "Community booster" (2.2): what the money is for, raised against the
/// goal, supporters, and Donate ([onDonate] null hides it).
class FundingCard extends StatelessWidget {
  const FundingCard({super.key, required this.event, this.onDonate});
  final api.EventDetail event;
  final VoidCallback? onDonate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final goal = event.fundingGoalMinor;
    return JcPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.volunteer_activism_outlined,
                size: 18,
                color: JcColors.navy,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.eventDetailCommunityBooster,
                  style: const TextStyle(color: JcColors.navy, fontSize: 13),
                ),
              ),
              if (event.fundingPercent != null)
                Text(
                  l10n.eventDetailFunded(event.fundingPercent!),
                  style: const TextStyle(fontSize: 11, color: JcColors.muted),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text(l10n.eventDetailHelpFund, style: const TextStyle(fontSize: 18)),
          if (event.fundingDescription.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              event.fundingDescription,
              style: const TextStyle(fontSize: 12, color: JcColors.muted),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.eventDetailRaised(
                    eventMoney(context, event.raisedMinor, event.currency),
                  ),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              if (goal != null)
                Text(
                  l10n.eventDetailGoal(
                    eventMoney(context, goal, event.currency),
                  ),
                  style: const TextStyle(fontSize: 11, color: JcColors.muted),
                ),
            ],
          ),
          if (event.fundingPercent != null) ...[
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: (event.fundingPercent! / 100).clamp(0, 1),
              minHeight: 6,
              color: JcColors.primary,
              backgroundColor: JcColors.track,
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
          ],
          if (event.supporterCount > 0) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                AvatarStack(
                  people: [
                    for (final p in event.supportersPreview)
                      (first: p.firstName, last: p.lastName, url: p.avatarUrl),
                  ],
                  total: event.supporterCount,
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.eventSupporters(event.supporterCount),
                  style: const TextStyle(fontSize: 11, color: JcColors.muted),
                ),
              ],
            ),
          ],
          if (onDonate != null) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: onDonate,
                icon: const Icon(Icons.volunteer_activism_outlined, size: 18),
                label: Text(l10n.eventDetailDonate),
                style: FilledButton.styleFrom(
                  backgroundColor: JcColors.gold,
                  foregroundColor: JcColors.navyDark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
