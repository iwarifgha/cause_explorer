// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cause_explorer/main.dart';
import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/router.dart';
import 'package:cause_explorer/view_model/auth_view_model.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await setupLocator();
  });

  tearDownAll(() async {
    await locator.reset();
  });

  testWidgets('splash screen opens the bottom-navigation shell', (
    WidgetTester tester,
  ) async {
    final authViewModel = locator<AuthViewModel>();
    final router = createRouter(authViewModel);
    await tester.pumpWidget(
      MyApp(authViewModel: authViewModel, router: router),
    );

    expect(find.text('Kindred'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();

    expect(find.text('Kindred Impact'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));

    await tester.tap(find.byIcon(Icons.notifications_none));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    final causeTitle = find.text('Clean Water for Turkana');
    await tester.ensureVisible(causeTitle);
    await tester.pumpAndSettle();
    await tester.tap(causeTitle);
    await tester.pumpAndSettle();

    expect(
      find.text('Turkana County, Kenya • 18 days remaining'),
      findsOneWidget,
    );

    final supportButton = find.text('Support this Cause');
    await tester.scrollUntilVisible(
      supportButton,
      400,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(supportButton);
    await tester.pumpAndSettle();

    expect(find.text('Support cause'), findsOneWidget);
    expect(find.text('Clean Water for Turkana'), findsOneWidget);
    router.dispose();
  });
}
