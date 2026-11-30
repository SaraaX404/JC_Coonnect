import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/network/api_page.dart';
import 'package:jc_connect_app/src/features/events/domain/event_filters.dart';

/// Events, RSVPs, reactions, participants, comments and donations
/// (`/events/...`, `/donations/...`). Throws [ApiException].
class EventsRepository {
  const EventsRepository(this._api);
  final api.JcApi _api;

  static const pageSize = 20;

  /// Live events this member may see, soonest first. Without a date range
  /// the server lists events that haven't ended; with one, events overlapping
  /// it.
  Future<ApiPage<api.Event>> events(
    EventFilters filters, {
    String? cursor,
    int size = pageSize,
    DateTime? from,
    DateTime? to,
  }) async {
    final range = filters.range(DateTime.now());
    final start = from ?? range?.start;
    final end = to ?? range?.end;
    final page = await apiCall(
      () => _api.events.eventsList(
        cursor: cursor,
        pageSize: size,
        search: filters.search.isEmpty ? null : filters.search,
        categoryGroup: filters.groups.isEmpty ? null : filters.groups.toList(),
        dateFrom: start?.toUtc().toIso8601String(),
        dateTo: end?.toUtc().toIso8601String(),
        going: filters.going ? true : null,
        hasSpots: filters.hasSpots ? true : null,
        donationsOpen: filters.donationsOpen ? true : null,
      ),
    );
    return ApiPage(
      page.data,
      cursor: cursorOf(page.meta.next),
      total: page.meta.total,
    );
  }

  Future<api.EventDetail> event(String id) =>
      _detail(() => _api.events.eventsRetrieve(id: id));

  /// "Join now": `my_rsvp` becomes going, or waitlisted when full.
  Future<api.EventDetail> join(String id) =>
      _detail(() => _api.events.eventsRsvpUpdate(id: id));

  /// "Cancel RSVP" / "Decline attendance".
  Future<api.EventDetail> leave(String id) =>
      _detail(() => _api.events.eventsRsvpDestroy(id: id));

  /// Sets the caller's reaction; null removes it.
  Future<api.EventDetail> react(String id, api.ReactionKindEnum? kind) =>
      _detail(
        () => kind == null
            ? _api.events.eventsReactionDestroy(id: id)
            : _api.events.eventsReactionUpdate(
                id: id,
                body: api.ReactionInputRequest(kind: kind),
              ),
      );

  /// Who's going, without the caller: their own row is [me] (null when not
  /// going).
  Future<({ApiPage<api.Participant> page, api.Participant? me})> participants(
    String id, {
    String? cursor,
    String? search,
    api.EventsParticipantsListMemberType? memberType,
  }) async {
    final page = await apiCall(
      () => _api.events.eventsParticipantsList(
        id: id,
        cursor: cursor,
        pageSize: pageSize,
        search: search == null || search.isEmpty ? null : search,
        memberType: memberType,
      ),
    );
    final me = switch (page.meta.additionalProperties['me']) {
      final Map<String, Object?> json => api.Participant.fromJson(json),
      _ => null,
    };
    return (
      page: ApiPage(
        page.data,
        cursor: cursorOf(page.meta.next),
        total: page.meta.total,
      ),
      me: me,
    );
  }

  /// Newest first, or most liked with [top]. [parentId] lists a comment's
  /// replies.
  Future<ApiPage<api.Comment>> comments(
    String id, {
    String? cursor,
    int size = pageSize,
    bool top = false,
    String? parentId,
  }) async {
    final page = await apiCall(
      () => _api.events.eventsCommentsList(
        id: id,
        cursor: cursor,
        pageSize: size,
        ordering: top ? '-like_count' : null,
        parentId: parentId,
      ),
    );
    return ApiPage(
      page.data,
      cursor: cursorOf(page.meta.next),
      total: page.meta.total,
    );
  }

  Future<api.Comment> addComment(
    String id,
    String body, {
    String? parentId,
  }) async => (await apiCall(
    () => _api.events.eventsCommentsCreate(
      id: id,
      body: api.CommentInputRequest(body: body, parentId: parentId),
    ),
  )).data;

  Future<api.Comment> likeComment(
    String id,
    String commentId, {
    required bool like,
  }) async => (await apiCall(
    () => like
        ? _api.events.eventsCommentsLikeUpdate(id: id, commentId: commentId)
        : _api.events.eventsCommentsLikeDestroy(id: id, commentId: commentId),
  )).data;

  Future<void> deleteComment(String id, String commentId) => apiCall(
    () => _api.events.eventsCommentsDestroy(id: id, commentId: commentId),
  );

  /// Creates a pending donation and its Stripe payment. Send the same
  /// [idempotencyKey] only when retrying the same attempt after a network
  /// error.
  Future<api.StartedDonation> startDonation(
    String id, {
    required int amountMinor,
    required String message,
    required bool anonymous,
    required String idempotencyKey,
  }) async => (await apiCall(
    () => _api.events.eventsDonationsCreate(
      id: id,
      body: api.StartDonationRequest(
        amountMinor: amountMinor,
        message: message,
        isAnonymous: anonymous,
        idempotencyKey: idempotencyKey,
      ),
    ),
  )).data;

  Future<api.Donation> donation(String donationId) async => (await apiCall(
    () => _api.donations.donationsRetrieve(id: donationId),
  )).data;

  /// Emails the receipt again (409 `not_completed` before it is paid).
  Future<void> emailReceipt(String donationId) =>
      apiCall(() => _api.donations.donationsReceiptCreate(id: donationId));

  Future<api.EventDetail> _detail(
    Future<api.EventDetailEnvelope> Function() call,
  ) async => (await apiCall(call)).data;
}

final eventsRepositoryProvider = Provider<EventsRepository>(
  (ref) => EventsRepository(ref.watch(jcApiProvider)),
);
