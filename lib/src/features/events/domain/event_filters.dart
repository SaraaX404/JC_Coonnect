import 'package:jc_api/jc_api.dart' as api;

/// A span of local time; [end] is exclusive.
typedef DateSpan = ({DateTime start, DateTime end});

enum EventDateChoice { anyTime, thisWeek, thisMonth, custom }

/// The category chips, in display order. Fixed groups, so members never need
/// the category settings permission.
const eventGroups = [
  api.EventsListCategoryGroupItem.academic,
  api.EventsListCategoryGroupItem.sports,
  api.EventsListCategoryGroupItem.artsCulture,
  api.EventsListCategoryGroupItem.community,
  api.EventsListCategoryGroupItem.other,
];

/// What the events list asks the server for: the search box, the category
/// chips and the filter sheet share this one state.
class EventFilters {
  const EventFilters({
    this.search = '',
    this.groups = const {},
    this.date = EventDateChoice.anyTime,
    this.customRange,
    this.going = false,
    this.donationsOpen = false,
    this.hasSpots = false,
  });

  final String search;
  final Set<api.EventsListCategoryGroupItem> groups;
  final EventDateChoice date;

  /// Days picked with "Pick a date range…" (when [date] is custom), end
  /// exclusive.
  final DateSpan? customRange;
  final bool going;
  final bool donationsOpen;
  final bool hasSpots;

  /// Filters other than the search box are set.
  bool get active =>
      groups.isNotEmpty ||
      date != EventDateChoice.anyTime ||
      going ||
      donationsOpen ||
      hasSpots;

  /// How many sheet filters are set (the filter button's badge).
  int get count =>
      groups.length +
      (date == EventDateChoice.anyTime ? 0 : 1) +
      (going ? 1 : 0) +
      (donationsOpen ? 1 : 0) +
      (hasSpots ? 1 : 0);

  /// The device-local range for [date], from the start of today; null for
  /// any time (the server then lists events that haven't ended).
  DateSpan? range(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return switch (date) {
      EventDateChoice.anyTime => null,
      // Weeks end on Sunday night.
      EventDateChoice.thisWeek => (
        start: today,
        end: today.add(Duration(days: 8 - today.weekday)),
      ),
      EventDateChoice.thisMonth => (
        start: today,
        end: DateTime(now.year, now.month + 1),
      ),
      EventDateChoice.custom => customRange,
    };
  }

  EventFilters copyWith({
    String? search,
    Set<api.EventsListCategoryGroupItem>? groups,
    EventDateChoice? date,
    DateSpan? customRange,
    bool? going,
    bool? donationsOpen,
    bool? hasSpots,
  }) => EventFilters(
    search: search ?? this.search,
    groups: groups ?? this.groups,
    date: date ?? this.date,
    customRange: customRange ?? this.customRange,
    going: going ?? this.going,
    donationsOpen: donationsOpen ?? this.donationsOpen,
    hasSpots: hasSpots ?? this.hasSpots,
  );

  /// Clears every sheet filter and keeps the search.
  EventFilters reset() => EventFilters(search: search);
}
