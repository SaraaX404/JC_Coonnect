import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_events_repository.dart';
import '../../helpers/pump_app.dart';

Future<GoRouter> _pumpHome(WidgetTester tester) {
  // Phone width, tall enough to build every section.
  tester.view
    ..physicalSize = const Size(1170, 6000)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  // Events and their details load from the API; never hit a server here.
  return pumpRouter(
    tester,
    location: Routes.home,
    overrides: [FakeEventsRepository().asOverride],
  );
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home greets the member and shows every area', (tester) async {
    await _pumpHome(tester);

    expect(find.text('Welcome back, Malik'), findsOneWidget);
    for (final area in [
      'Events',
      'Education',
      'Alumni Connect',
      'Payments',
      'Donations',
      'Merchandise',
    ]) {
      expect(find.text(area), findsOneWidget);
    }
    expect(find.text('Upcoming events'), findsOneWidget);
    expect(find.text('PTA & Teacher Consultation Meet'), findsOneWidget);
    expect(find.text('Latest news'), findsOneWidget);
  });

  testWidgets('calendar button opens my calendar', (tester) async {
    final router = await _pumpHome(tester);
    await _tap(tester, find.byTooltip('My calendar'));

    expect(router.state.uri.path, Routes.calendar);
  });

  testWidgets('calendar link on upcoming events opens my calendar', (
    tester,
  ) async {
    final router = await _pumpHome(tester);
    await _tap(tester, find.text('Calendar'));

    expect(router.state.uri.path, Routes.calendar);
  });

  testWidgets('events tile opens events', (tester) async {
    final router = await _pumpHome(tester);
    await _tap(tester, find.text('Events'));

    expect(router.state.uri.path, Routes.events);
  });

  testWidgets('an upcoming event opens its details', (tester) async {
    final router = await _pumpHome(tester);
    await _tap(tester, find.text('PTA & Teacher Consultation Meet'));

    expect(router.state.uri.path, Routes.event('3'));
  });

  testWidgets('home in the bottom bar returns to home', (tester) async {
    final router = await _pumpHome(tester);
    await _tap(tester, find.text('Events'));
    await _tap(tester, find.byIcon(Icons.home_filled));

    expect(router.state.uri.path, Routes.home);
  });
}
