import 'package:intl/intl.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:material_ui/material_ui.dart';

/// How the events screens show API values. Times arrive in UTC and are
/// shown in the device's time zone.
String _locale(BuildContext context) =>
    Localizations.localeOf(context).toString();

/// "10:00 AM – 1:00 PM".
String eventTimeRange(BuildContext context, DateTime start, DateTime end) {
  final time = DateFormat.jm(_locale(context));
  return context.l10n.eventTimeRange(
    time.format(start.toLocal()),
    time.format(end.toLocal()),
  );
}

/// "Tuesday, November 18, 2025".
String eventLongDate(BuildContext context, DateTime at) =>
    DateFormat.yMMMMEEEEd(_locale(context)).format(at.toLocal());

/// "Tue, Nov 18".
String eventShortDate(BuildContext context, DateTime at) =>
    DateFormat.MMMEd(_locale(context)).format(at.toLocal());

/// "Academic • STEM".
String eventCategory(BuildContext context, api.CategoryRef category) =>
    context.l10n.eventsCategoryLabel(
      context.l10n.eventsCategoryGroup(category.categoryGroup),
      category.name,
    );

/// Minor units of [currency] ("JMD") as "$1,200.00", or "$1,200" when
/// [whole] (quick amount chips). The division is for display only; amounts
/// stay integers everywhere else.
String eventMoney(
  BuildContext context,
  int minor,
  String currency, {
  bool whole = false,
}) => NumberFormat.simpleCurrency(
  locale: _locale(context),
  name: currency,
  decimalDigits: whole ? 0 : null,
).format(minor / 100);

/// The organizing department, or the organizing member's name.
String eventOrganizer(api.Ref? department, api.MemberRef? member) =>
    department?.name ??
    (member == null ? '' : personName(member.firstName, member.lastName));

String personName(String first, String last) => '$first $last'.trim();

/// "Just now", "5m ago", "2h ago", "3d ago", then the date.
String timeAgo(BuildContext context, DateTime at, {DateTime? now}) {
  final l10n = context.l10n;
  final age = (now ?? DateTime.now()).difference(at);
  if (age.inMinutes < 1) return l10n.eventDetailJustNow;
  if (age.inHours < 1) return l10n.eventTimeAgoMinutes(age.inMinutes);
  if (age.inDays < 1) return l10n.eventTimeAgoHours(age.inHours);
  if (age.inDays < 7) return l10n.eventTimeAgoDays(age.inDays);
  return eventShortDate(context, at);
}

/// Copy for an RSVP, reaction or comment call that failed (`error.code`).
String eventErrorMessage(BuildContext context, ApiException error) {
  final l10n = context.l10n;
  return switch (error.code) {
    'event_full' => l10n.eventErrorFull,
    'event_cancelled' => l10n.eventErrorCancelled,
    'event_ended' => l10n.eventErrorEnded,
    'rsvp_closed' => l10n.eventErrorRsvpClosed,
    'donations_closed' => l10n.donationErrorClosed,
    _ => error.message(l10n),
  };
}
