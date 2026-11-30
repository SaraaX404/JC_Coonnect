import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/network/api_page.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_bottom_nav.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/rsvp_flow.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_chip.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_skeleton.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_state_message.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/person_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "4 · Participants": who's going, searchable and filtered by member
/// type. The user's own row is pinned first with "Decline Attendance"; a
/// Join button floats while they aren't going.
class EventParticipantsScreen extends ConsumerStatefulWidget {
  const EventParticipantsScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<EventParticipantsScreen> createState() =>
      _EventParticipantsScreenState();
}

class _EventParticipantsScreenState
    extends ConsumerState<EventParticipantsScreen> {
  final _search = TextEditingController();
  Timer? _debounce;
  String _query = '';
  api.EventsParticipantsListMemberType? _type;
  api.Participant? _me;
  api.EventDetail? _event;
  late final _list = PagedItems<api.Participant>(_fetch, idOf: (p) => p.id);

  static const _types = [
    api.EventsParticipantsListMemberType.student,
    api.EventsParticipantsListMemberType.staff,
    api.EventsParticipantsListMemberType.alumni,
    api.EventsParticipantsListMemberType.guardian,
  ];

  EventsRepository get _events => ref.read(eventsRepositoryProvider);

  Future<ApiPage<api.Participant>> _fetch(String? cursor) async {
    final result = await _events.participants(
      widget.id,
      cursor: cursor,
      search: _query,
      memberType: _type,
    );
    if (cursor == null) _me = result.me;
    return result.page;
  }

  @override
  void initState() {
    super.initState();
    _list.addListener(_changed);
    unawaited(_reload());
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _debounce?.cancel();
    _list
      ..removeListener(_changed)
      ..dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    await _list.reload();
    try {
      final event = await _events.event(widget.id);
      if (mounted) setState(() => _event = event);
    } on ApiException {
      // Without the event the Join button stays hidden.
    }
  }

  void _onSearch(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _query = text.trim();
      unawaited(_list.reload());
    });
  }

  void _filter(api.EventsParticipantsListMemberType? type) {
    setState(() => _type = type);
    unawaited(_list.reload());
  }

  bool get _canJoin {
    final event = _event;
    return event != null &&
        event.myRsvp == null &&
        event.rsvpEnabled &&
        event.status != api.EventStatusEnum.cancelled;
  }

  Future<void> _join() async {
    final joined = await joinEvent(
      context,
      _events,
      id: widget.id,
      optimistic: () {},
      rollback: () {},
    );
    if (joined != null && mounted) {
      setState(() => _event = joined);
      unawaited(_list.reload());
    }
  }

  Future<void> _decline() async {
    final me = _me;
    final left = await leaveEvent(
      context,
      _events,
      id: widget.id,
      decline: true,
      optimistic: () => setState(() => _me = null),
      rollback: () => setState(() => _me = me),
    );
    if (left != null && mounted) setState(() => _event = left);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // The user's row shows on the unfiltered list only.
    final me = _query.isEmpty && _type == null ? _me : null;
    final total = (_list.total ?? _list.items.length) + (me == null ? 0 : 1);
    return JcScaffold(
      title: l10n.eventParticipantsTitle,
      background: const ColoredBox(color: JcColors.canvas),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: SizedBox(
              height: 40,
              child: TextField(
                key: const ValueKey('participants-search'),
                controller: _search,
                onChanged: _onSearch,
                decoration: InputDecoration(
                  hintText: l10n.eventParticipantsSearchHint,
                  prefixIcon: const Icon(Icons.search, size: 18),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: JcColors.border),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                for (final type in [null, ..._types]) ...[
                  EventChip(
                    label: _chipLabel(l10n, type, total),
                    selected: _type == type,
                    onTap: () => _filter(type),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          Expanded(child: _body(l10n, me, total)),
          const JcBottomNav(),
        ],
      ),
    );
  }

  String _chipLabel(
    AppLocalizations l10n,
    api.EventsParticipantsListMemberType? type,
    int total,
  ) {
    final label = l10n.eventParticipantsType(type?.toJson() ?? 'all');
    return _type == type && _list.loaded
        ? l10n.eventParticipantsChip(label, total)
        : label;
  }

  Widget _body(AppLocalizations l10n, api.Participant? me, int total) {
    if (_list.error != null && _list.items.isEmpty) {
      return EventStateMessage(
        icon: Icons.wifi_off_rounded,
        title: l10n.systemServerErrorTitle,
        message: _list.error!.message(l10n),
        action: l10n.systemTryAgain,
        onAction: () => unawaited(_reload()),
      );
    }
    if (!_list.loaded) return const EventSkeleton(rows: true);
    final filtered = _query.isNotEmpty || _type != null;
    if (_list.items.isEmpty && me == null) {
      return SingleChildScrollView(
        child: filtered
            ? EventStateMessage(
                icon: Icons.person_search_outlined,
                title: l10n.eventParticipantsNoResults,
                message: '',
              )
            : EventStateMessage(
                icon: Icons.group_outlined,
                title: l10n.eventParticipantsEmptyTitle,
                message: l10n.eventParticipantsEmptyMessage,
                action: _canJoin ? l10n.eventParticipantsJoinEvent : null,
                onAction: _join,
              ),
      );
    }
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (n) {
            if (n.metrics.extentAfter < 300) unawaited(_list.loadMore());
            return false;
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 14, 12, 96),
            children: [
              if (_query.isNotEmpty)
                Text(
                  l10n.eventsResultsFor(total, _query),
                  style: const TextStyle(fontSize: 13, color: JcColors.muted),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.eventParticipantsGoing,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: JcColors.softBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$total',
                        style: const TextStyle(
                          fontSize: 11,
                          color: JcColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 6),
              if (me != null)
                _ParticipantRow(
                  person: me,
                  name: l10n.eventYou,
                  trailing: TextButton(
                    onPressed: _decline,
                    style: TextButton.styleFrom(
                      foregroundColor: JcColors.error,
                      textStyle: const TextStyle(fontSize: 12),
                    ),
                    child: Text(l10n.eventParticipantsDecline),
                  ),
                ),
              for (final person in _list.items)
                _ParticipantRow(
                  person: person,
                  name: personName(person.firstName, person.lastName),
                  trailing: Text(
                    l10n.eventMemberType(person.memberType),
                    style: const TextStyle(fontSize: 11, color: JcColors.muted),
                  ),
                ),
              if (_list.loading)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
            ],
          ),
        ),
        if (_canJoin)
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton.extended(
              onPressed: _join,
              backgroundColor: JcColors.primary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: Text(l10n.eventParticipantsJoin),
            ),
          ),
      ],
    );
  }
}

class _ParticipantRow extends StatelessWidget {
  const _ParticipantRow({
    required this.person,
    required this.name,
    required this.trailing,
  });
  final api.Participant person;
  final String name;
  final Widget trailing;

  @override
  Widget build(BuildContext context) => Container(
    height: 52,
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: JcColors.divider)),
    ),
    child: Row(
      children: [
        PersonAvatar(
          first: person.firstName,
          last: person.lastName,
          url: person.avatarUrl,
          size: 30,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            name,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14),
          ),
        ),
        trailing,
      ],
    ),
  );
}
