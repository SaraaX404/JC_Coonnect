import 'package:flutter_riverpod/misc.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/network/api_page.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/data/stripe_payments.dart';
import 'package:jc_connect_app/src/features/events/domain/event_filters.dart';

import 'event_fixtures.dart';

/// Answers the events screens' calls from fields the test sets. Calls a
/// test didn't plan for fail loudly (noSuchMethod).
class FakeEventsRepository implements EventsRepository {
  FakeEventsRepository({
    List<api.Event>? list,
    api.EventDetail? detail,
    this.donations = const [],
  }) : list = list ?? [eventCard()],
       detail = detail ?? eventDetail();

  List<api.Event> list;
  api.EventDetail detail;

  /// Thrown by `event()` instead of answering (a 404, offline…).
  ApiException? detailError;

  /// What each `GET /donations/{id}` returns, in order; the last repeats.
  List<api.Donation> donations;
  int donationPolls = 0;
  final searches = <String>[];

  Override get asOverride => eventsRepositoryProvider.overrideWithValue(this);

  @override
  Future<ApiPage<api.Event>> events(
    EventFilters filters, {
    String? cursor,
    int size = EventsRepository.pageSize,
    DateTime? from,
    DateTime? to,
  }) async {
    searches.add(filters.search);
    final query = filters.search.toLowerCase();
    final items = list
        .where((e) => e.title.toLowerCase().contains(query))
        .toList();
    return ApiPage(items, total: items.length);
  }

  @override
  Future<api.EventDetail> event(String id) async =>
      detailError == null ? detail : throw detailError!;

  @override
  Future<ApiPage<api.Comment>> comments(
    String id, {
    String? cursor,
    int size = EventsRepository.pageSize,
    bool top = false,
    String? parentId,
  }) async => const ApiPage([], total: 0);

  @override
  Future<api.EventDetail> join(String id) async => detail = detail.copyWith(
    myRsvp: api.MyRsvpEnum.going,
    goingCount: detail.goingCount + 1,
  );

  @override
  Future<api.StartedDonation> startDonation(
    String id, {
    required int amountMinor,
    required String message,
    required bool anonymous,
    required String idempotencyKey,
  }) async => startedDonation();

  @override
  Future<api.Donation> donation(String donationId) async =>
      donations[(donationPolls++).clamp(0, donations.length - 1)];

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

/// Stripe's sheet stand-in: returns [outcome] without showing anything.
class FakeStripePayments implements StripePayments {
  FakeStripePayments(this.outcome);
  final PaymentOutcome outcome;

  Override get asOverride => stripePaymentsProvider.overrideWithValue(this);

  @override
  Future<PaymentOutcome> pay({
    required String clientSecret,
    required String publishableKey,
    required String merchantName,
  }) async => outcome;
}
