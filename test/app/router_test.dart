import 'package:flutter_test/flutter_test.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/event_fixtures.dart';
import '../helpers/fake_events_repository.dart';
import '../helpers/pump_app.dart';

void main() {
  testWidgets('event route with a known id opens the event details', (
    tester,
  ) async {
    await pumpRouter(
      tester,
      location: Routes.event('evt-1'),
      overrides: [FakeEventsRepository().asOverride],
    );

    expect(find.text('Event details'), findsOneWidget);
    expect(find.text('FTC Robotics Autonomous Demo'), findsOneWidget);
  });

  testWidgets('event route the server hides shows not available', (
    tester,
  ) async {
    final events = FakeEventsRepository()
      ..detailError = const ApiException(404, 'not_found');
    await pumpRouter(
      tester,
      location: Routes.event('missing'),
      overrides: [events.asOverride],
    );

    expect(find.text('This event isn’t available'), findsOneWidget);
  });

  testWidgets('events search sends the query after typing pauses', (
    tester,
  ) async {
    final events = FakeEventsRepository(
      list: [
        eventCard(),
        eventCard({'id': 'evt-2', 'title': 'Annual STEM & Science Camp'}),
      ],
    );
    await pumpRouter(
      tester,
      location: Routes.events,
      overrides: [events.asOverride],
    );
    expect(find.text('Annual STEM & Science Camp'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('event-search-input')),
      'FTC',
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(events.searches.last, 'FTC');
    expect(find.text('1 result for “FTC”'), findsOneWidget);
    expect(find.text('Annual STEM & Science Camp'), findsNothing);
  });

  testWidgets('events card tap opens details and Join Now joins', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 6000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final events = FakeEventsRepository();
    await pumpRouter(
      tester,
      location: Routes.events,
      overrides: [events.asOverride],
    );

    await tester.tap(find.text('FTC Robotics Autonomous Demo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Join Now'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes'));
    await tester.pumpAndSettle();

    expect(find.text('You’ve successfully joined this event!'), findsOneWidget);
    expect(find.text('You’re going!'), findsOneWidget);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel RSVP'), findsOneWidget);
    expect(find.text('87 people going'), findsOneWidget);
    // Let the toast's timer run out.
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('events cancelled event shows the banner and no RSVP', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 6000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final events = FakeEventsRepository(
      detail: eventDetail({
        'status': 'cancelled',
        'cancellation_reason': 'Venue unavailable',
      }),
    );
    await pumpRouter(
      tester,
      location: Routes.event('evt-1'),
      overrides: [events.asOverride],
    );

    expect(find.text('This event was cancelled'), findsOneWidget);
    expect(find.text('Venue unavailable'), findsOneWidget);
    expect(find.text('Join Now'), findsNothing);
    expect(find.text('Donate'), findsNothing);
  });
}
