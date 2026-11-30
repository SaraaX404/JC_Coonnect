import 'package:flutter_test/flutter_test.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/theme/jc_theme.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/rsvp_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/event_fixtures.dart';

Future<List<String>> _pump(
  WidgetTester tester,
  Map<String, Object?> overrides,
) async {
  final taps = <String>[];
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: jcTheme(),
      home: Scaffold(
        body: RsvpCard(
          event: eventDetail(overrides),
          onJoin: () => taps.add('join'),
          onLeave: () => taps.add('leave'),
          onSeeAll: () => taps.add('see all'),
        ),
      ),
    ),
  );
  return taps;
}

void main() {
  testWidgets('rsvp card when not going offers Join Now', (tester) async {
    final taps = await _pump(tester, {'my_rsvp': null});

    expect(find.text('● Open to All'), findsOneWidget);
    expect(find.text('Cancel RSVP'), findsNothing);
    await tester.tap(find.text('Join Now'));
    expect(taps, ['join']);
  });

  testWidgets('rsvp card when going is confirmed with Cancel RSVP', (
    tester,
  ) async {
    final taps = await _pump(tester, {'my_rsvp': 'going', 'going_count': 87});

    expect(find.text('● Confirmed'), findsOneWidget);
    expect(find.text('87 people going'), findsOneWidget);
    expect(find.text('Join Now'), findsNothing);
    await tester.tap(find.text('Cancel RSVP'));
    expect(taps, ['leave']);
  });

  testWidgets('rsvp card when waitlisted explains and offers to leave', (
    tester,
  ) async {
    final taps = await _pump(tester, {'my_rsvp': 'waitlisted'});

    expect(find.text('● Waitlisted'), findsOneWidget);
    expect(
      find.text('You’re on the waitlist. We’ll email you if a spot opens.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Leave waitlist'));
    expect(taps, ['leave']);
  });

  testWidgets('rsvp card for a cancelled event has no RSVP button', (
    tester,
  ) async {
    await _pump(tester, {'status': 'cancelled', 'my_rsvp': 'going'});

    expect(find.text('● Cancelled'), findsOneWidget);
    expect(find.text('Join Now'), findsNothing);
    expect(find.text('Cancel RSVP'), findsNothing);
  });

  testWidgets('rsvp card with a capacity shows the spots left', (
    tester,
  ) async {
    await _pump(tester, {'capacity': 100, 'spots_left': 3});

    expect(find.text('● 3 spots left'), findsOneWidget);
  });
}
