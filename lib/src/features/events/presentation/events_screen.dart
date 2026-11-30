import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/network/api_page.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/widgets/jc_bottom_nav.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/domain/event_filters.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/rsvp_flow.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_calendar.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_chip.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_filter_sheet.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_list_card.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_skeleton.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_state_message.dart';
import 'package:material_ui/material_ui.dart';

/// Figma "1 · Events": search, category chips, filter sheet, the list
/// (infinite scroll, pull to refresh) and the month calendar.
class EventsScreen extends ConsumerStatefulWidget {
  const EventsScreen({super.key});

  @override
  ConsumerState<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends ConsumerState<EventsScreen> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  Timer? _debounce;
  EventFilters _filters = const EventFilters();
  late final _list = PagedItems<api.Event>(
    (cursor) => _events.events(_filters, cursor: cursor),
    idOf: (event) => event.id,
  );

  bool _calendar = false;
  DateTime _month = _firstOfMonth(DateTime.now());
  DateTime _day = DateTime.now();
  List<api.Event> _monthEvents = const [];
  bool _monthLoading = false;
  ApiException? _monthError;
  int _monthRequest = 0;

  EventsRepository get _events => ref.read(eventsRepositoryProvider);

  static DateTime _firstOfMonth(DateTime day) => DateTime(day.year, day.month);

  @override
  void initState() {
    super.initState();
    _list.addListener(_changed);
    _searchFocus.addListener(_changed);
    unawaited(_list.reload());
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _debounce?.cancel();
    _list
      ..removeListener(_changed)
      ..dispose();
    _searchFocus.dispose();
    _search.dispose();
    super.dispose();
  }

  void _apply(EventFilters filters) {
    setState(() => _filters = filters);
    unawaited(_reload());
  }

  Future<void> _reload() async {
    await (_calendar ? _loadMonth() : _list.reload());
  }

  void _onSearch(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (text.trim() != _filters.search) {
        _apply(_filters.copyWith(search: text.trim()));
      }
    });
  }

  void _clearSearch() {
    _debounce?.cancel();
    _search.clear();
    if (_filters.search.isNotEmpty) _apply(_filters.copyWith(search: ''));
  }

  void _cancelSearch() {
    _clearSearch();
    _searchFocus.unfocus();
  }

  Future<void> _loadMonth() async {
    final request = ++_monthRequest;
    setState(() {
      _monthLoading = true;
      _monthError = null;
    });
    try {
      // ponytail: one 200-event page per month; follow meta.next if a month
      // ever holds more.
      final page = await _events.events(
        _filters,
        size: 200,
        from: _month,
        to: DateTime(_month.year, _month.month + 1),
      );
      if (!mounted || request != _monthRequest) return;
      setState(() => _monthEvents = page.items);
    } on ApiException catch (e) {
      if (mounted && request == _monthRequest) setState(() => _monthError = e);
    } finally {
      if (mounted && request == _monthRequest) {
        setState(() => _monthLoading = false);
      }
    }
  }

  void _toggleCalendar() {
    setState(() => _calendar = !_calendar);
    unawaited(_reload());
  }

  void _showMonth(DateTime month) {
    final now = DateTime.now();
    setState(() {
      _month = month;
      _day = month.year == now.year && month.month == now.month ? now : month;
    });
    unawaited(_loadMonth());
  }

  Future<void> _filterSheet() async {
    final next = await EventFilterSheet.show(context, _filters);
    if (next != null) _apply(next);
  }

  Future<void> _open(api.Event event) async {
    await context.push(Routes.event(event.id));
    // Back from details: refresh this card only, so the list keeps its
    // place (the user may have joined or reacted there).
    try {
      final fresh = await _events.event(event.id);
      if (mounted) _replace(_card(event, fresh));
    } on ApiException {
      // Keep the card as it was.
    }
  }

  /// [event] with the RSVP fields of [detail].
  api.Event _card(api.Event event, api.EventDetail detail) => event.copyWith(
    myRsvp: detail.myRsvp,
    goingCount: detail.goingCount,
    goingPreview: detail.goingPreview,
    spotsLeft: detail.spotsLeft,
    status: detail.status,
    raisedMinor: detail.raisedMinor,
    fundingPercent: detail.fundingPercent,
    supporterCount: detail.supporterCount,
  );

  void _replace(api.Event event) {
    _list.replace(event);
    setState(() {
      _monthEvents = [
        for (final e in _monthEvents) e.id == event.id ? event : e,
      ];
    });
  }

  Future<void> _rsvp(api.Event event) async {
    final detail = await joinEvent(
      context,
      _events,
      id: event.id,
      optimistic: () => _replace(
        event.copyWith(
          myRsvp: api.MyRsvpEnum.going,
          goingCount: event.goingCount + 1,
        ),
      ),
      rollback: () => _replace(event),
    );
    if (detail != null && mounted) _replace(_card(event, detail));
  }

  /// "Academic · This month" for the summary line.
  String _filterLabels() {
    final l10n = context.l10n;
    return [
      for (final group in eventGroups)
        if (_filters.groups.contains(group))
          l10n.eventsCategoryGroup(group.toJson()),
      switch (_filters.date) {
        EventDateChoice.anyTime => null,
        EventDateChoice.thisWeek => l10n.eventsThisWeek,
        EventDateChoice.thisMonth => l10n.eventsDateThisMonth,
        EventDateChoice.custom => l10n.eventsDatePickRange,
      },
      if (_filters.going) l10n.eventsFilterGoing,
      if (_filters.donationsOpen) l10n.eventsFilterDonationsOpen,
      if (_filters.hasSpots) l10n.eventsFilterHasSpots,
    ].whereType<String>().join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final searching = _searchFocus.hasFocus || _search.text.isNotEmpty;
    return JcScaffold(
      title: l10n.eventsTitle,
      showBack: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Row(
              children: [
                Expanded(child: _searchField(l10n)),
                if (searching)
                  TextButton(
                    onPressed: _cancelSearch,
                    child: Text(l10n.eventsSearchCancel),
                  )
                else ...[
                  const SizedBox(width: 6),
                  _IconToggle(
                    tooltip: _calendar
                        ? l10n.eventsListView
                        : l10n.eventsCalendarView,
                    icon: Icons.calendar_today_outlined,
                    active: _calendar,
                    onTap: _toggleCalendar,
                  ),
                  const SizedBox(width: 6),
                  Badge(
                    isLabelVisible: _filters.count > 0,
                    label: Text('${_filters.count}'),
                    child: _IconToggle(
                      tooltip: l10n.eventsFilterTitle,
                      icon: Icons.tune,
                      active: _filters.active,
                      onTap: _filterSheet,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (_filters.search.isEmpty) ...[
            const SizedBox(height: 10),
            SizedBox(
              height: 36,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                scrollDirection: Axis.horizontal,
                children: [
                  EventChip(
                    label: l10n.eventsAllCategories,
                    selected: _filters.groups.isEmpty,
                    onTap: () => _apply(_filters.copyWith(groups: const {})),
                  ),
                  for (final group in eventGroups) ...[
                    const SizedBox(width: 8),
                    EventChip(
                      label: l10n.eventsCategoryGroup(group.toJson()),
                      selected: _filters.groups.contains(group),
                      onTap: () => _apply(
                        _filters.copyWith(
                          groups: _filters.groups.contains(group)
                              ? ({..._filters.groups}..remove(group))
                              : {..._filters.groups, group},
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
          Expanded(child: _calendar ? _calendarView(l10n) : _listView(l10n)),
          if (!_searchFocus.hasFocus) const JcBottomNav(),
        ],
      ),
    );
  }

  Widget _searchField(AppLocalizations l10n) => SizedBox(
    height: 40,
    child: TextField(
      key: const ValueKey('event-search-input'),
      controller: _search,
      focusNode: _searchFocus,
      onChanged: _onSearch,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: l10n.eventsSearchHint,
        prefixIcon: const Icon(Icons.search, size: 18),
        suffixIcon: _search.text.isEmpty
            ? null
            : IconButton(
                tooltip: l10n.eventsClearSearch,
                onPressed: _clearSearch,
                icon: const Icon(Icons.close, size: 16),
              ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: JcColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: JcColors.primary),
        ),
      ),
    ),
  );

  /// Above the list: search results count, or the active filters with
  /// "Clear all".
  Widget? _summary(AppLocalizations l10n) {
    final total = _list.total ?? _list.items.length;
    if (_filters.search.isNotEmpty) {
      return Text(
        l10n.eventsResultsFor(total, _filters.search),
        style: const TextStyle(fontSize: 13, color: JcColors.muted),
      );
    }
    if (!_filters.active) return null;
    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.eventsFilterSummary(_filterLabels(), total),
            style: const TextStyle(fontSize: 13, color: JcColors.muted),
          ),
        ),
        TextButton(
          onPressed: () => _apply(_filters.reset()),
          child: Text(l10n.eventsClearAll),
        ),
      ],
    );
  }

  Widget _listView(AppLocalizations l10n) {
    if (_list.error != null && _list.items.isEmpty) {
      return _ErrorState(onRetry: _list.reload);
    }
    if (!_list.loaded) return const EventSkeleton();
    if (_list.items.isEmpty) {
      return SingleChildScrollView(
        child: _filters.search.isNotEmpty
            ? EventStateMessage(
                icon: Icons.chat_bubble_outline,
                title: l10n.eventsEmptyTitle,
                message: l10n.eventsNoResultsMessage(_filters.search),
                action: l10n.eventsClearSearch,
                onAction: _clearSearch,
                filledAction: false,
              )
            : _filters.active
            ? EventStateMessage(
                icon: Icons.filter_alt_off_outlined,
                title: l10n.eventsNoFilterMatchesTitle,
                message: l10n.eventsNoFilterMatchesMessage,
                action: l10n.eventsResetFilters,
                onAction: () => _apply(_filters.reset()),
                filledAction: false,
              )
            : EventStateMessage(
                icon: Icons.event_outlined,
                title: l10n.eventsNoUpcomingTitle,
                message: l10n.eventsNoUpcomingMessage,
              ),
      );
    }
    final summary = _summary(l10n);
    // Unfiltered, the list is split into "This week" and "Coming up".
    final sections = summary == null;
    final weekEnd = const EventFilters(
      date: EventDateChoice.thisWeek,
    ).range(DateTime.now())!.end;
    bool thisWeek(api.Event e) => e.startsAt.toLocal().isBefore(weekEnd);
    final weekCount = _list.items.where(thisWeek).length;
    final rows = <Widget>[
      ?summary,
      for (final (i, event) in _list.items.indexed) ...[
        if (sections && i == 0 && thisWeek(event))
          _SectionHeader(
            title: l10n.eventsThisWeek,
            badge: l10n.eventsCount(weekCount),
          ),
        if (sections &&
            !thisWeek(event) &&
            (i == 0 || thisWeek(_list.items[i - 1])))
          _SectionHeader(title: l10n.eventsLater),
        EventListCard(
          event: event,
          featured: i == 0,
          onOpen: () => _open(event),
          onRsvp: () => _rsvp(event),
        ),
      ],
      if (_list.loading)
        const Center(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
    ];
    return RefreshIndicator(
      onRefresh: _list.reload,
      child: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.extentAfter < 400) unawaited(_list.loadMore());
          return false;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
          itemCount: rows.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (_, i) => rows[i],
        ),
      ),
    );
  }

  Widget _calendarView(AppLocalizations l10n) {
    if (_monthError != null && _monthEvents.isEmpty) {
      return _ErrorState(onRetry: _loadMonth);
    }
    final dayEvents = _monthEvents
        .where((e) => EventCalendar.on(e, _day))
        .toList();
    return RefreshIndicator(
      onRefresh: _loadMonth,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        children: [
          EventCalendar(
            month: _month,
            events: _monthEvents,
            selected: _day,
            onMonth: _showMonth,
            onDay: (day) => setState(() => _day = day),
          ),
          const SizedBox(height: 16),
          _SectionHeader(
            title: eventShortDate(context, _day),
            badge: _monthLoading ? null : l10n.eventsDayCount(dayEvents.length),
          ),
          const SizedBox(height: 8),
          if (_monthLoading)
            const LinearProgressIndicator(minHeight: 2)
          else if (dayEvents.isEmpty)
            Text(
              l10n.eventsCalendarEmptyDay,
              style: const TextStyle(fontSize: 14, color: JcColors.muted),
            ),
          for (final event in dayEvents) ...[
            EventListCard(
              event: event,
              featured: true,
              onOpen: () => _open(event),
              onRsvp: () => _rsvp(event),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.badge});
  final String title;
  final String? badge;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      if (badge != null)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: JcColors.softBlue,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            badge!,
            style: const TextStyle(
              fontSize: 11,
              color: JcColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
    ],
  );
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: EventStateMessage(
      icon: Icons.wifi_off_rounded,
      title: context.l10n.eventsLoadErrorTitle,
      message: context.l10n.eventsLoadErrorMessage,
      action: context.l10n.systemTryAgain,
      actionIcon: Icons.refresh,
      onAction: () => unawaited(onRetry()),
    ),
  );
}

class _IconToggle extends StatelessWidget {
  const _IconToggle({
    required this.tooltip,
    required this.icon,
    required this.active,
    required this.onTap,
  });
  final String tooltip;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: active ? JcColors.primary : Colors.white,
          border: Border.all(
            color: active ? JcColors.primary : JcColors.border,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 18,
          color: active ? Colors.white : JcColors.muted,
        ),
      ),
    ),
  );
}
