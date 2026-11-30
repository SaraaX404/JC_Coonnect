import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/domain/event_filters.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_chip.dart';
import 'package:material_ui/material_ui.dart';

/// "Events — filter sheet" (1.5). Pops the new [EventFilters] from "Show N
/// events"; N is counted live by the server as filters change.
class EventFilterSheet extends ConsumerStatefulWidget {
  const EventFilterSheet({super.key, required this.filters});
  final EventFilters filters;

  static Future<EventFilters?> show(
    BuildContext context,
    EventFilters filters,
  ) => showModalBottomSheet<EventFilters>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => EventFilterSheet(filters: filters),
  );

  @override
  ConsumerState<EventFilterSheet> createState() => _EventFilterSheetState();
}

class _EventFilterSheetState extends ConsumerState<EventFilterSheet> {
  late EventFilters filters = widget.filters;
  int? count;
  Timer? _debounce;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_count());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _set(EventFilters next) {
    setState(() => filters = next);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      unawaited(_count());
    });
  }

  Future<void> _count() async {
    final request = ++_request;
    try {
      final page = await ref
          .read(eventsRepositoryProvider)
          .events(filters, size: 1);
      if (mounted && request == _request) setState(() => count = page.total);
    } on ApiException {
      // The button falls back to "Show events" without a number.
      if (mounted && request == _request) setState(() => count = null);
    }
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 2),
    );
    if (picked == null) return;
    _set(
      filters.copyWith(
        date: EventDateChoice.custom,
        customRange: (
          start: picked.start,
          end: picked.end.add(const Duration(days: 1)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    final custom = filters.customRange;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.eventsFilterTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.commonClose,
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 18),
                ),
              ],
            ),
            const Divider(color: JcColors.border),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Section(l10n.eventsFilterCategory),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final group in eventGroups)
                          EventChip(
                            label: l10n.eventsCategoryGroup(group.toJson()),
                            selected: filters.groups.contains(group),
                            onTap: () => _set(
                              filters.copyWith(
                                groups: filters.groups.contains(group)
                                    ? ({...filters.groups}..remove(group))
                                    : {...filters.groups, group},
                              ),
                            ),
                          ),
                      ],
                    ),
                    _Section(l10n.eventsFilterDate),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final (choice, label) in [
                          (EventDateChoice.anyTime, l10n.eventsDateAnyTime),
                          (EventDateChoice.thisWeek, l10n.eventsThisWeek),
                          (EventDateChoice.thisMonth, l10n.eventsDateThisMonth),
                        ])
                          EventChip(
                            label: label,
                            selected: filters.date == choice,
                            onTap: () => _set(filters.copyWith(date: choice)),
                          ),
                        EventChip(
                          label:
                              filters.date == EventDateChoice.custom &&
                                  custom != null
                              ? l10n.eventsDateRange(
                                  DateFormat.MMMd(locale).format(custom.start),
                                  DateFormat.MMMd(locale).format(
                                    custom.end.subtract(
                                      const Duration(days: 1),
                                    ),
                                  ),
                                )
                              : l10n.eventsDatePickRange,
                          selected: filters.date == EventDateChoice.custom,
                          onTap: _pickRange,
                        ),
                      ],
                    ),
                    _Section(l10n.eventsFilterShowOnly),
                    _Check(
                      label: l10n.eventsFilterGoing,
                      value: filters.going,
                      onChanged: (v) => _set(filters.copyWith(going: v)),
                    ),
                    _Check(
                      label: l10n.eventsFilterDonationsOpen,
                      hint: l10n.eventsFilterDonationsOpenHint,
                      value: filters.donationsOpen,
                      onChanged: (v) =>
                          _set(filters.copyWith(donationsOpen: v)),
                    ),
                    _Check(
                      label: l10n.eventsFilterHasSpots,
                      value: filters.hasSpots,
                      onChanged: (v) => _set(filters.copyWith(hasSpots: v)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => _set(filters.reset()),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: JcColors.text,
                        side: const BorderSide(color: JcColors.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(l10n.eventsFilterReset),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FilledButton(
                      key: const ValueKey('filter-apply'),
                      onPressed: () => Navigator.pop(context, filters),
                      style: FilledButton.styleFrom(
                        backgroundColor: JcColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        count == null
                            ? l10n.eventsTitle
                            : l10n.eventsFilterShow(count!),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 10),
    child: Text(
      label,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
  );
}

class _Check extends StatelessWidget {
  const _Check({
    required this.label,
    required this.value,
    required this.onChanged,
    this.hint,
  });
  final String label;
  final String? hint;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => CheckboxListTile(
    value: value,
    onChanged: (v) => onChanged(v ?? false),
    controlAffinity: ListTileControlAffinity.leading,
    contentPadding: EdgeInsets.zero,
    dense: true,
    visualDensity: VisualDensity.compact,
    title: Text(label, style: const TextStyle(fontSize: 14)),
    subtitle: hint == null
        ? null
        : Text(
            hint!,
            style: const TextStyle(fontSize: 12, color: JcColors.muted),
          ),
  );
}
