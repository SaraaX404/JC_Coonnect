import 'package:flutter_test/flutter_test.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:jc_connect_app/src/features/events/data/stripe_payments.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/event_fixtures.dart';
import '../../helpers/fake_events_repository.dart';
import '../../helpers/pump_app.dart';

Future<FakeEventsRepository> _donate(
  WidgetTester tester, {
  required List<String> statuses,
  PaymentOutcome outcome = PaymentOutcome.submitted,
}) async {
  tester.view.physicalSize = const Size(1170, 6000);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final events = FakeEventsRepository(
    donations: [for (final s in statuses) donation(s)],
  );
  await pumpRouter(
    tester,
    location: Routes.eventDonate('evt-1'),
    overrides: [events.asOverride, FakeStripePayments(outcome).asOverride],
  );
  await tester.tap(find.byKey(const ValueKey('donate-button')));
  await tester.pump();
  return events;
}

void main() {
  testWidgets('donation polls until completed then shows the receipt', (
    tester,
  ) async {
    final events = await _donate(tester, statuses: ['pending', 'completed']);

    expect(find.text('Processing…'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('Thank You for Your Donation!'), findsOneWidget);
    expect(find.text('JC-251117-0482'), findsOneWidget);
    expect(find.text('Visa •••• 4242'), findsOneWidget);
    expect(events.donationPolls, 2);
  });

  testWidgets('donation polling a failed payment shows the decline', (
    tester,
  ) async {
    await _donate(tester, statuses: ['failed']);
    await tester.pump();

    expect(find.text('Payment didn’t go through'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('donation still pending after 30 seconds shows confirming', (
    tester,
  ) async {
    final events = await _donate(tester, statuses: ['pending']);
    await tester.pump(const Duration(seconds: 31));
    await tester.pump();

    expect(find.text('We’re confirming your payment'), findsOneWidget);
    expect(events.donationPolls, 15);
  });

  testWidgets('donation sheet closed by the user returns to the form', (
    tester,
  ) async {
    final events = await _donate(
      tester,
      statuses: ['pending'],
      outcome: PaymentOutcome.cancelled,
    );
    await tester.pump();

    expect(find.byKey(const ValueKey('donate-button')), findsOneWidget);
    expect(events.donationPolls, 0);
  });

  testWidgets('donation custom amount under the minimum shows the error', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 6000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpRouter(
      tester,
      location: Routes.eventDonate('evt-1'),
      overrides: [FakeEventsRepository().asOverride],
    );
    await tester.tap(find.text('Custom'));
    await tester.pump();
    await tester.enterText(
      find.byKey(const ValueKey('donation-custom')),
      '50',
    );
    await tester.pump();

    expect(find.textContaining('Minimum donation is'), findsOneWidget);
    final button = tester.widget<ButtonStyleButton>(
      find.byKey(const ValueKey('donate-button')),
    );
    expect(button.onPressed, isNull);
  });
}
