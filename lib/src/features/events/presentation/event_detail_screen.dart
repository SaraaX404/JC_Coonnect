import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/core/widgets/jc_bottom_nav.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/presentation/comment_actions.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/rsvp_flow.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/comment_composer.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/comment_tile.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_state_message.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/funding_card.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/reaction_bar.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/rsvp_card.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "2 · Event details": hero, info, about, agenda, RSVP, funding,
/// reactions and the newest comments. Refetches when the app resumes, so a
/// waitlist promotion shows up.
class EventDetailScreen extends ConsumerStatefulWidget {
  const EventDetailScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends ConsumerState<EventDetailScreen> {
  api.EventDetail? _event;
  ApiException? _error;
  List<api.Comment> _comments = const [];
  bool _sending = false;
  late final AppLifecycleListener _lifecycle;

  static const _previewSize = 3;

  EventsRepository get _events => ref.read(eventsRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(_load()));
    unawaited(_load());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final event = await _events.event(widget.id);
      final comments = await _events.comments(widget.id, size: _previewSize);
      if (!mounted) return;
      setState(() {
        _event = event;
        _comments = comments.items;
        _error = null;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  void _set(api.EventDetail event) => setState(() => _event = event);

  Future<void> _join() async {
    final before = _event!;
    final result = await joinEvent(
      context,
      _events,
      id: widget.id,
      optimistic: () => _set(
        before.copyWith(
          myRsvp: api.MyRsvpEnum.going,
          goingCount: before.goingCount + 1,
        ),
      ),
      rollback: () => _set(before),
    );
    if (result != null && mounted) _set(result);
  }

  Future<void> _leave() async {
    final before = _event!;
    final result = await leaveEvent(
      context,
      _events,
      id: widget.id,
      optimistic: () => _set(
        before.copyWith(
          myRsvp: null,
          goingCount:
              before.goingCount -
              (before.myRsvp == api.MyRsvpEnum.going ? 1 : 0),
        ),
      ),
      rollback: () => _set(before),
    );
    if (result != null && mounted) _set(result);
  }

  Future<void> _react(api.ReactionKindEnum? kind) async {
    final before = _event!;
    _set(
      before.copyWith(
        myReaction: kind,
        reactions: ReactionBar.moved(
          before.reactions,
          before.myReaction,
          kind,
        ),
      ),
    );
    try {
      final result = await _events.react(widget.id, kind);
      if (mounted) _set(result);
    } on ApiException catch (e) {
      if (!mounted) return;
      _set(before);
      showToast(context, eventErrorMessage(context, e), kind: ToastKind.error);
    }
  }

  Future<bool> _post(String body) async {
    setState(() => _sending = true);
    final comment = await postComment(
      context,
      _events,
      eventId: widget.id,
      body: body,
    );
    if (!mounted) return false;
    setState(() {
      _sending = false;
      if (comment != null) {
        _comments = [comment, ..._comments].take(_previewSize).toList();
        _event = _event!.copyWith(commentCount: _event!.commentCount + 1);
      }
    });
    return comment != null;
  }

  void _replaceComment(api.Comment comment) => setState(() {
    _comments = [for (final c in _comments) c.id == comment.id ? comment : c];
  });

  Future<void> _delete(api.Comment comment) async {
    if (!await deleteComment(
      context,
      _events,
      eventId: widget.id,
      comment: comment,
    )) {
      return;
    }
    if (!mounted) return;
    setState(() {
      _comments = _comments.where((c) => c.id != comment.id).toList();
      _event = _event!.copyWith(
        commentCount: _event!.commentCount - 1 - comment.replyCount,
      );
    });
  }

  /// Opens a sub-screen and refetches when it closes (it may have changed
  /// the RSVP, the funding or the comments).
  Future<void> _push(String location) async {
    await context.push(location);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final event = _event;
    final Widget body;
    if (event == null && _error != null) {
      body = SingleChildScrollView(
        child: _error!.status == 404
            ? EventStateMessage(
                icon: Icons.event_busy_outlined,
                title: l10n.eventDetailNotAvailableTitle,
                message: l10n.eventDetailNotAvailableMessage,
              )
            : EventStateMessage(
                icon: Icons.wifi_off_rounded,
                title: l10n.systemServerErrorTitle,
                message: _error!.message(l10n),
                action: l10n.systemTryAgain,
                actionIcon: Icons.refresh,
                onAction: () => unawaited(_load()),
              ),
      );
    } else if (event == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = RefreshIndicator(onRefresh: _load, child: _details(event));
    }
    return JcScaffold(
      title: l10n.eventDetailTitle,
      background: const ColoredBox(color: JcColors.canvas),
      child: Column(
        children: [
          Expanded(child: body),
          const JcBottomNav(),
        ],
      ),
    );
  }

  Widget _details(api.EventDetail event) {
    final l10n = context.l10n;
    final cancelled = event.status == api.EventStatusEnum.cancelled;
    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        _Hero(event: event),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                event.title,
                style: const TextStyle(
                  fontSize: 24,
                  height: 1.3,
                  color: JcColors.navyDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (cancelled) ...[
                const SizedBox(height: 12),
                _CancelledBanner(event: event),
              ],
              const SizedBox(height: 16),
              _InfoRow(
                icon: Icons.calendar_today_outlined,
                label: l10n.eventDetailDateTime,
                value: l10n.eventDetailDateTimeValue(
                  eventLongDate(context, event.startsAt),
                  eventTimeRange(context, event.startsAt, event.endsAt),
                ),
              ),
              _InfoRow(
                icon: Icons.location_on_outlined,
                label: l10n.commonLocation,
                value: event.location.name,
              ),
              if (eventOrganizer(
                event.organizerDepartment,
                event.organizerMember,
              ).isNotEmpty)
                _InfoRow(
                  icon: Icons.groups_outlined,
                  label: l10n.eventDetailOrganizer,
                  value: eventOrganizer(
                    event.organizerDepartment,
                    event.organizerMember,
                  ),
                ),
              if (event.description.isNotEmpty) ...[
                const SizedBox(height: 10),
                _Heading(l10n.eventDetailAbout),
                const SizedBox(height: 8),
                Text(
                  event.description,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: JcColors.muted,
                  ),
                ),
              ],
              if (event.sessions.isNotEmpty) ...[
                const SizedBox(height: 18),
                _Heading(l10n.eventDetailAgenda),
                for (final session in event.sessions)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(session.title),
                    subtitle: Text(
                      eventTimeRange(
                        context,
                        session.startsAt,
                        session.endsAt,
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () => unawaited(addToCalendar(event)),
                icon: const Icon(Icons.calendar_today_outlined, size: 18),
                label: Text(l10n.eventDetailAddToCalendar),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                  foregroundColor: JcColors.navy,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: JcColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              if (event.rsvpEnabled) ...[
                const SizedBox(height: 16),
                RsvpCard(
                  event: event,
                  onJoin: _join,
                  onLeave: _leave,
                  onSeeAll: () => _push(Routes.eventParticipants(widget.id)),
                ),
              ],
              if (event.isDonationFunded) ...[
                const SizedBox(height: 16),
                FundingCard(
                  event: event,
                  onDonate: cancelled
                      ? null
                      : () => _push(Routes.eventDonate(widget.id)),
                ),
              ],
              const SizedBox(height: 20),
              _Heading(l10n.eventDetailReactions),
              const SizedBox(height: 10),
              ReactionBar(
                counts: event.reactions,
                mine: event.myReaction,
                onReact: cancelled ? null : _react,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _Heading(l10n.eventDetailComments)),
                  _CountBadge(event.commentCount),
                ],
              ),
              const SizedBox(height: 10),
              if (!cancelled) CommentComposer(onSend: _post, sending: _sending),
              if (_comments.isEmpty)
                EventStateMessage(
                  icon: Icons.chat_bubble_outline,
                  title: l10n.eventCommentsEmptyTitle,
                  message: l10n.eventCommentsEmptyMessage,
                ),
              for (final comment in _comments) ...[
                const SizedBox(height: 10),
                CommentTile(
                  comment: comment,
                  onLike: () => toggleCommentLike(
                    context,
                    _events,
                    eventId: widget.id,
                    comment: comment,
                    apply: _replaceComment,
                  ),
                  onReply: cancelled
                      ? null
                      : () => _push(Routes.eventComments(widget.id)),
                  onDelete: () => _delete(comment),
                ),
              ],
              if (event.commentCount > _comments.length) ...[
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () => _push(Routes.eventComments(widget.id)),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(40),
                    foregroundColor: JcColors.text,
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: JcColors.border),
                  ),
                  child: Text(l10n.eventCommentsViewAll(event.commentCount)),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.event});
  final api.EventDetail event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final placeholder = Container(
      color: const Color(0xFFE5EAF2),
      alignment: Alignment.center,
      child: const Icon(Icons.event, size: 56, color: JcColors.titleBlue),
    );
    return SizedBox(
      height: 220,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (event.coverUrl == null)
            placeholder
          else
            Image.network(
              event.coverUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => placeholder,
            ),
          Positioned(
            left: 16,
            bottom: 12,
            child: Row(
              children: [
                _HeroPill(
                  label: eventCategory(context, event.category),
                  color: JcColors.gold,
                  textColor: const Color(0xFF432305),
                ),
                if (event.myRsvp == api.MyRsvpEnum.going &&
                    event.status != api.EventStatusEnum.cancelled) ...[
                  const SizedBox(width: 8),
                  _HeroPill(
                    label: l10n.eventDetailYoureGoing,
                    color: JcColors.green,
                    textColor: Colors.white,
                    icon: Icons.check,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({
    required this.label,
    required this.color,
    required this.textColor,
    this.icon,
  });
  final String label;
  final Color color;
  final Color textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 13, color: textColor),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

class _CancelledBanner extends StatelessWidget {
  const _CancelledBanner({required this.event});
  final api.EventDetail event;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFFEF2F2),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFFECACA)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.event_busy_outlined, color: JcColors.error, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.eventDetailCancelledTitle,
                style: const TextStyle(
                  color: JcColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (event.cancellationReason.isNotEmpty)
                Text(
                  event.cancellationReason,
                  style: const TextStyle(fontSize: 13),
                ),
              if (event.cancellationMessage.isNotEmpty)
                Text(
                  event.cancellationMessage,
                  style: const TextStyle(fontSize: 13, color: JcColors.muted),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(color: JcColors.shadow, blurRadius: 2, offset: Offset(0, 1)),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: JcColors.pillBlue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: JcColors.navy),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: JcColors.muted),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.35,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      fontSize: 16,
      color: JcColors.navyDark,
      fontWeight: FontWeight.w600,
    ),
  );
}

class _CountBadge extends StatelessWidget {
  const _CountBadge(this.count);
  final int count;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: JcColors.softBlue,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      '$count',
      style: const TextStyle(
        fontSize: 11,
        color: JcColors.primary,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
