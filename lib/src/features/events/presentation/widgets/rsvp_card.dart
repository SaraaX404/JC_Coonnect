import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_panel.dart';
import 'package:jc_connect_app/src/core/widgets/jc_pill.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/avatar_stack.dart';
import 'package:material_ui/material_ui.dart';

/// "Are you going?" (2.2 / 2.3): Join Now while not going, Cancel RSVP once
/// going or waitlisted, no button for a cancelled event. Who's going below.
class RsvpCard extends StatelessWidget {
  const RsvpCard({
    super.key,
    required this.event,
    required this.onJoin,
    required this.onLeave,
    required this.onSeeAll,
  });
  final api.EventDetail event;
  final VoidCallback onJoin;
  final VoidCallback onLeave;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cancelled = event.status == api.EventStatusEnum.cancelled;
    final rsvp = event.myRsvp;
    final pill = cancelled
        ? l10n.eventDetailCancelledPill
        : switch (rsvp) {
            api.MyRsvpEnum.going => l10n.eventDetailConfirmed,
            api.MyRsvpEnum.waitlisted => l10n.eventDetailWaitlisted,
            _ when event.spotsLeft != null => l10n.eventDetailSpotsLeft(
              event.spotsLeft!,
            ),
            _ => l10n.eventDetailOpenToAll,
          };
    return JcPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (rsvp == api.MyRsvpEnum.going && !cancelled) ...[
                const Icon(
                  Icons.check_circle_outline,
                  size: 18,
                  color: JcColors.green,
                ),
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Text(
                  l10n.eventDetailAreYouGoing,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              JcPill(pill),
            ],
          ),
          if (!cancelled) ...[
            const SizedBox(height: 12),
            if (rsvp == api.MyRsvpEnum.waitlisted) ...[
              Text(
                l10n.eventDetailOnWaitlist,
                style: const TextStyle(fontSize: 13, color: JcColors.muted),
              ),
              const SizedBox(height: 8),
            ],
            SizedBox(
              height: 44,
              child: rsvp == null
                  ? FilledButton.icon(
                      onPressed: onJoin,
                      icon: const Icon(Icons.check, size: 18),
                      label: Text(l10n.eventDetailJoinNow),
                      style: FilledButton.styleFrom(
                        backgroundColor: JcColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    )
                  : OutlinedButton(
                      onPressed: onLeave,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: JcColors.text,
                        side: const BorderSide(color: JcColors.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        rsvp == api.MyRsvpEnum.waitlisted
                            ? l10n.eventDetailLeaveWaitlist
                            : l10n.eventDetailCancelRsvp,
                      ),
                    ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              AvatarStack(
                people: [
                  for (final p in event.goingPreview)
                    (first: p.firstName, last: p.lastName, url: p.avatarUrl),
                ],
                total: event.goingCount,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.eventDetailPeopleGoing(event.goingCount),
                  style: const TextStyle(fontSize: 12, color: JcColors.muted),
                ),
              ),
              TextButton(
                onPressed: onSeeAll,
                style: TextButton.styleFrom(
                  foregroundColor: JcColors.navy,
                  textStyle: const TextStyle(fontSize: 12),
                ),
                child: Text(l10n.eventDetailSeeAll),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
