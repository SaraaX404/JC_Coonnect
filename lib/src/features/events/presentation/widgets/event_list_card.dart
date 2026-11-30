import 'package:intl/intl.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/avatar_stack.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "Events — list" card: date tile, category, title, time, venue,
/// who's going and the RSVP state. [featured] (the next event) gets the
/// navy edge.
class EventListCard extends StatelessWidget {
  const EventListCard({
    super.key,
    required this.event,
    required this.onOpen,
    required this.onRsvp,
    this.featured = false,
  });
  final api.Event event;

  /// Card or "Going" tapped: open the event.
  final VoidCallback onOpen;

  /// "+ RSVP" tapped (only shown when the user can join).
  final VoidCallback onRsvp;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final start = event.startsAt.toLocal();
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: featured
              ? const Border(left: BorderSide(color: JcColors.navy, width: 4))
              : null,
          boxShadow: const [
            BoxShadow(
              color: JcColors.shadow,
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DateTile(
                    month: DateFormat.MMM(locale).format(start).toUpperCase(),
                    day: DateFormat.d(locale).format(start),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CategoryChip(eventCategory(context, event.category)),
                        const SizedBox(height: 5),
                        Text(
                          event.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        _Meta(
                          icon: Icons.schedule_outlined,
                          label: eventTimeRange(
                            context,
                            event.startsAt,
                            event.endsAt,
                          ),
                        ),
                        _Meta(
                          icon: Icons.location_on_outlined,
                          label: event.location.name,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 46,
              color: const Color(0xFFF8FAFC),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  AvatarStack(
                    people: [
                      for (final p in event.goingPreview)
                        (
                          first: p.firstName,
                          last: p.lastName,
                          url: p.avatarUrl,
                        ),
                    ],
                    total: event.goingCount,
                  ),
                  if (event.goingCount > 0) ...[
                    const SizedBox(width: 6),
                    Text(
                      context.l10n.eventGoingCount(event.goingCount),
                      style: const TextStyle(
                        fontSize: 11,
                        color: JcColors.muted,
                      ),
                    ),
                  ],
                  const Spacer(),
                  _RsvpAction(event: event, onOpen: onOpen, onRsvp: onRsvp),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RsvpAction extends StatelessWidget {
  const _RsvpAction({
    required this.event,
    required this.onOpen,
    required this.onRsvp,
  });
  final api.Event event;
  final VoidCallback onOpen;
  final VoidCallback onRsvp;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (event.status == api.EventStatusEnum.cancelled) {
      return _Badge(label: l10n.eventCardCancelled, color: JcColors.error);
    }
    return switch (event.myRsvp) {
      api.MyRsvpEnum.going => OutlinedButton.icon(
        onPressed: onOpen,
        icon: const Icon(Icons.check, size: 15),
        label: Text(l10n.eventCardGoing),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 30),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          foregroundColor: JcColors.text,
          backgroundColor: Colors.white,
          side: const BorderSide(color: JcColors.border),
          textStyle: const TextStyle(fontSize: 12),
        ),
      ),
      api.MyRsvpEnum.waitlisted => _Badge(
        label: l10n.eventCardWaitlisted,
        color: JcColors.navy,
      ),
      _ when event.rsvpEnabled => FilledButton.icon(
        onPressed: onRsvp,
        icon: const Icon(Icons.add, size: 15),
        label: Text(l10n.eventCardRsvp),
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 30),
          padding: const EdgeInsets.symmetric(horizontal: 13),
          backgroundColor: JcColors.primary,
          textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
      _ => const SizedBox.shrink(),
    };
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Text(
      label,
      style: TextStyle(
        fontSize: 11,
        color: color,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

class _DateTile extends StatelessWidget {
  const _DateTile({required this.month, required this.day});
  final String month;
  final String day;

  @override
  Widget build(BuildContext context) => Container(
    width: 48,
    height: 56,
    decoration: BoxDecoration(
      color: const Color(0xFFEAF2FF),
      borderRadius: BorderRadius.circular(7),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          month,
          style: const TextStyle(
            fontSize: 11,
            color: JcColors.navy,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          day,
          style: const TextStyle(
            fontSize: 20,
            height: 1.1,
            color: JcColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: JcColors.selectedBlue,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 11,
        color: JcColors.primary,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 2),
    child: Row(
      children: [
        Icon(icon, size: 13, color: JcColors.muted),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: JcColors.muted),
          ),
        ),
      ],
    ),
  );
}
