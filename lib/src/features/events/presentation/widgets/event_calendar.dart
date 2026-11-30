import 'package:intl/intl.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The month grid of "Events — calendar view" (1.7): Sunday-first weeks,
/// a gold dot under days with [events], today outlined, [selected] filled.
class EventCalendar extends StatelessWidget {
  const EventCalendar({
    super.key,
    required this.month,
    required this.events,
    required this.selected,
    required this.onMonth,
    required this.onDay,
  });

  /// The first day of the shown month (local).
  final DateTime month;
  final List<api.Event> events;
  final DateTime selected;
  final ValueChanged<DateTime> onMonth;
  final ValueChanged<DateTime> onDay;

  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Whether [event] takes place on [day] (local), multi-day events included.
  static bool on(api.Event event, DateTime day) {
    final start = event.startsAt.toLocal();
    final end = event.endsAt.toLocal();
    final dayStart = DateTime(day.year, day.month, day.day);
    return start.isBefore(dayStart.add(const Duration(days: 1))) &&
        end.isAfter(dayStart);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    // DateTime.weekday: Monday 1 … Sunday 7; the grid starts on Sunday.
    final first = month.subtract(Duration(days: month.weekday % 7));
    final today = DateTime.now();
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: JcColors.shadow,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _MonthButton(
                tooltip: l10n.eventsCalendarPreviousMonth,
                icon: Icons.chevron_left,
                onTap: () => onMonth(DateTime(month.year, month.month - 1)),
              ),
              Expanded(
                child: Text(
                  DateFormat.yMMMM(locale).format(month),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _MonthButton(
                tooltip: l10n.eventsCalendarNextMonth,
                icon: Icons.chevron_right,
                onTap: () => onMonth(DateTime(month.year, month.month + 1)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // 2023-01-01 is a Sunday.
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: Text(
                    DateFormat.EEEEE(locale).format(DateTime(2023, 1, 1 + i)),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12, color: JcColors.muted),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var week = 0; week < 6; week++)
            Row(
              children: [
                for (var d = 0; d < 7; d++)
                  Expanded(
                    child: _Day(
                      day: DateTime(
                        first.year,
                        first.month,
                        first.day + week * 7 + d,
                      ),
                      month: month,
                      today: today,
                      selected: selected,
                      events: events,
                      onTap: onDay,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({
    required this.day,
    required this.month,
    required this.today,
    required this.selected,
    required this.events,
    required this.onTap,
  });
  final DateTime day;
  final DateTime month;
  final DateTime today;
  final DateTime selected;
  final List<api.Event> events;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final inMonth = day.month == month.month;
    final isSelected = EventCalendar.sameDay(day, selected);
    final isToday = EventCalendar.sameDay(day, today);
    final hasEvents = inMonth && events.any((e) => EventCalendar.on(e, day));
    return InkWell(
      onTap: inMonth ? () => onTap(day) : null,
      customBorder: const CircleBorder(),
      child: SizedBox(
        height: 48,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? JcColors.primary : null,
                borderRadius: BorderRadius.circular(8),
                border: isToday && !isSelected
                    ? Border.all(color: JcColors.primary)
                    : null,
              ),
              child: Text(
                '${day.day}',
                style: TextStyle(
                  fontSize: 14,
                  color: isSelected
                      ? Colors.white
                      : inMonth
                      ? JcColors.text
                      : JcColors.muted.withValues(alpha: 0.5),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                color: hasEvents ? JcColors.gold : null,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthButton extends StatelessWidget {
  const _MonthButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });
  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => IconButton.outlined(
    tooltip: tooltip,
    onPressed: onTap,
    icon: Icon(icon, size: 18),
    style: IconButton.styleFrom(
      side: const BorderSide(color: JcColors.border),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}
