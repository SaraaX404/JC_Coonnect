import 'package:add_2_calendar/add_2_calendar.dart' as calendar;
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/core/widgets/jc_confirm_sheet.dart';
import 'package:material_ui/material_ui.dart';

/// Join (3.1–3.3, 3.6): asks first, then [optimistic] shows the user as
/// going while the call runs and [rollback] undoes it if the call fails.
/// Returns the server's event, null when the user said no or it failed.
Future<api.EventDetail?> joinEvent(
  BuildContext context,
  EventsRepository events, {
  required String id,
  required VoidCallback optimistic,
  required VoidCallback rollback,
}) async {
  final l10n = context.l10n;
  final yes = await JcConfirmSheet.show(
    context,
    JcConfirmSheet(
      title: l10n.eventJoinConfirmTitle,
      primary: l10n.commonYes,
      secondary: l10n.commonNo,
    ),
  );
  if (yes != true || !context.mounted) return null;
  optimistic();
  try {
    final event = await events.join(id);
    if (!context.mounted) return event;
    if (event.myRsvp == api.MyRsvpEnum.waitlisted) {
      showToast(context, l10n.eventDetailOnWaitlist, kind: ToastKind.info);
      return event;
    }
    showToast(context, l10n.eventJoinedToast);
    final add = await JcConfirmSheet.show(
      context,
      JcConfirmSheet(
        title: l10n.eventJoinedSheetTitle,
        message: l10n.eventJoinedSheetMessage(event.title),
        primary: l10n.eventJoinedSheetAdd,
        primaryIcon: Icons.calendar_today_outlined,
        secondary: l10n.eventJoinedSheetNotNow,
      ),
    );
    if (add == true) await addToCalendar(event);
    return event;
  } on ApiException catch (e) {
    rollback();
    if (context.mounted) {
      showToast(
        context,
        e.code == null || e.code == 'unreadable_response'
            ? l10n.eventJoinFailed
            : eventErrorMessage(context, e),
        kind: ToastKind.error,
      );
    }
    return null;
  }
}

/// Cancel RSVP (3.4 / 3.5), or "Decline attendance" from participants
/// (4.6) when [decline]. Same contract as [joinEvent].
Future<api.EventDetail?> leaveEvent(
  BuildContext context,
  EventsRepository events, {
  required String id,
  required VoidCallback optimistic,
  required VoidCallback rollback,
  bool decline = false,
}) async {
  final l10n = context.l10n;
  final cancel = await JcConfirmSheet.show(
    context,
    JcConfirmSheet(
      title: decline ? l10n.eventDeclineTitle : l10n.eventCancelRsvpTitle,
      message: decline ? l10n.eventDeclineMessage : l10n.eventCancelRsvpMessage,
      primary: l10n.eventKeepMySpot,
      secondary: decline
          ? l10n.eventDeclineConfirm
          : l10n.eventDetailCancelRsvp,
      destructive: true,
    ),
  );
  // The destructive choice is the secondary button.
  if (cancel != false || !context.mounted) return null;
  optimistic();
  try {
    final event = await events.leave(id);
    if (context.mounted) {
      showToast(context, l10n.eventRsvpCancelledToast, kind: ToastKind.info);
    }
    return event;
  } on ApiException catch (e) {
    rollback();
    if (context.mounted) {
      showToast(context, eventErrorMessage(context, e), kind: ToastKind.error);
    }
    return null;
  }
}

/// Opens the device calendar's "new event" screen (no backend call).
Future<void> addToCalendar(api.EventDetail event) =>
    calendar.Add2Calendar.addEvent2Cal(
      calendar.Event(
        title: event.title,
        description: event.description,
        location: event.location.name,
        startDate: event.startsAt.toLocal(),
        endDate: event.endsAt.toLocal(),
      ),
    );
