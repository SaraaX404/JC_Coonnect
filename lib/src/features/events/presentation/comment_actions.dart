import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_sheet.dart';
import 'package:material_ui/material_ui.dart';

/// Likes or unlikes [comment]: [apply] gets the optimistic row, then the
/// server's, or the original again when the call fails.
Future<void> toggleCommentLike(
  BuildContext context,
  EventsRepository events, {
  required String eventId,
  required api.Comment comment,
  required ValueChanged<api.Comment> apply,
}) async {
  final like = !comment.myLike;
  apply(
    comment.copyWith(
      myLike: like,
      likeCount: comment.likeCount + (like ? 1 : -1),
    ),
  );
  try {
    apply(await events.likeComment(eventId, comment.id, like: like));
  } on ApiException catch (e) {
    apply(comment);
    if (context.mounted) {
      showToast(context, eventErrorMessage(context, e), kind: ToastKind.error);
    }
  }
}

/// Asks, then deletes the user's own [comment]. Returns whether it went.
Future<bool> deleteComment(
  BuildContext context,
  EventsRepository events, {
  required String eventId,
  required api.Comment comment,
}) async {
  final l10n = context.l10n;
  final keep = await EventSheet.show(
    context,
    EventSheet(
      title: l10n.eventCommentDeleteTitle,
      primary: l10n.commonCancel,
      secondary: l10n.eventCommentDelete,
      destructive: true,
    ),
  );
  if (keep != false || !context.mounted) return false;
  try {
    await events.deleteComment(eventId, comment.id);
    return true;
  } on ApiException catch (e) {
    if (context.mounted) {
      showToast(context, eventErrorMessage(context, e), kind: ToastKind.error);
    }
    return false;
  }
}

/// Posts a comment or reply; shows the error and returns null on failure.
Future<api.Comment?> postComment(
  BuildContext context,
  EventsRepository events, {
  required String eventId,
  required String body,
  String? parentId,
}) async {
  try {
    return await events.addComment(eventId, body, parentId: parentId);
  } on ApiException catch (e) {
    if (context.mounted) {
      showToast(context, eventErrorMessage(context, e), kind: ToastKind.error);
    }
    return null;
  }
}
