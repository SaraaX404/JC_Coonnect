import 'package:intl/intl.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// "Just now", "5m ago", "2h ago", "3d ago", then the date ("Tue, Nov 18").
String timeAgo(BuildContext context, DateTime at, {DateTime? now}) {
  final l10n = context.l10n;
  final age = (now ?? DateTime.now()).difference(at);
  if (age.inMinutes < 1) return l10n.eventDetailJustNow;
  if (age.inHours < 1) return l10n.eventTimeAgoMinutes(age.inMinutes);
  if (age.inDays < 1) return l10n.eventTimeAgoHours(age.inHours);
  if (age.inDays < 7) return l10n.eventTimeAgoDays(age.inDays);
  return DateFormat.MMMEd(
    Localizations.localeOf(context).toString(),
  ).format(at.toLocal());
}
