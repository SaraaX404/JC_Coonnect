import 'package:flutter_test/flutter_test.dart';
import 'package:jc_connect_app/src/core/routing/routes.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/education_fixtures.dart';
import '../../helpers/fake_education_repository.dart';
import '../../helpers/pump_app.dart';

Future<void> _pump(
  WidgetTester tester,
  FakeEducationRepository repo, {
  String location = Routes.education,
}) async {
  tester.view
    ..physicalSize = const Size(1170, 6000)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await pumpRouter(tester, location: location, overrides: [repo.asOverride]);
}

void main() {
  testWidgets('education without chosen subjects asks to select them', (
    tester,
  ) async {
    await _pump(
      tester,
      FakeEducationRepository(data: myEducation(selected: const [])),
    );

    expect(find.text('Select subjects'), findsOneWidget);
    expect(find.text('Mathematics'), findsNothing);
  });

  testWidgets('education with chosen subjects shows only those subjects', (
    tester,
  ) async {
    await _pump(tester, FakeEducationRepository());

    expect(find.textContaining('My subjects ·'), findsOneWidget);
    expect(find.text('Mathematics'), findsWidgets);
    expect(find.text('Chemistry'), findsNothing);
  });

  testWidgets('education for a guardian lists children and opens one', (
    tester,
  ) async {
    await _pump(
      tester,
      FakeEducationRepository(kids: [child('c-1', 'Kemar Test')]),
    );

    expect(find.text('Whose progress do you want to see?'), findsOneWidget);
    await tester.tap(find.text('Kemar Test'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'You’re viewing your child’s progress. Only they can open lessons.',
      ),
      findsOneWidget,
    );
    expect(find.text('Subject progress'), findsOneWidget);
  });

  testWidgets('comment with a blocked word shows the language notice', (
    tester,
  ) async {
    await _pump(
      tester,
      FakeEducationRepository(),
      location: Routes.lessonComments('math-3'),
    );

    await tester.enterText(find.byType(TextField), 'this is stupid');
    await tester.pump();
    await tester.tap(find.byTooltip('Send'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Your comment contains words that aren’t allowed. '
        'Edit it and try again.',
      ),
      findsOneWidget,
    );
    expect(find.text('this is stupid'), findsOneWidget);
  });

  testWidgets('comment that posts appears under Mine', (tester) async {
    await _pump(
      tester,
      FakeEducationRepository(),
      location: Routes.lessonComments('math-3'),
    );

    await tester.enterText(find.byType(TextField), 'Is factorising faster?');
    await tester.pump();
    await tester.tap(find.byTooltip('Send'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('Mine'));
    await tester.tap(find.textContaining('Mine'));
    await tester.pumpAndSettle();

    expect(find.text('Is factorising faster?'), findsOneWidget);
  });

  testWidgets('choosing subjects for the first time saves them on the server', (
    tester,
  ) async {
    final repo = FakeEducationRepository(
      data: myEducation(selected: const []),
    );
    await _pump(tester, repo, location: Routes.educationChooseSubjects);

    await tester.tap(find.text('Chemistry'));
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm subjects'));
    await tester.pumpAndSettle();

    expect(repo.saved.single, contains('s-chem'));
  });
}
