import 'package:employee_directory/core/widgets/employee_card.dart';
import 'package:employee_directory/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// End-to-end sweep of all four screens against the real mock API
/// (dio + interceptor + bundled JSON asset).
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('dashboard → list → details → department chip → departments',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: EmployeeDirectoryApp()));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    // App opens on the dashboard.
    expect(find.text('Total employees'), findsOneWidget);
    // Total appears on the KPI tile and in the donut center.
    expect(find.text('48'), findsNWidgets(2));
    expect(find.text('Headcount by department'), findsOneWidget);
    expect(find.text('Recent joiners'), findsOneWidget);

    // Employees tab: list loaded from the mock API.
    await tester.tap(find.text('Employees'));
    await tester.pumpAndSettle(const Duration(seconds: 2));
    // SearchBar proves the tab actually switched (dashboard has cards too).
    expect(find.byType(SearchBar), findsOneWidget);
    expect(find.byType(EmployeeCard).hitTestable(), findsWidgets);

    // Search narrows.
    await tester.enterText(find.byType(SearchBar).first, 'aditya');
    await tester.pumpAndSettle();
    final narrowed = tester.widgetList(find.byType(EmployeeCard).hitTestable()).length;
    expect(narrowed, lessThan(48));
    await tester.enterText(find.byType(SearchBar).first, '');
    await tester.pumpAndSettle();

    // Details screen.
    await tester.tap(find.byType(EmployeeCard).hitTestable().first);
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);

    // Department chip jumps back to the pre-filtered directory.
    await tester.tap(find.byType(ActionChip));
    await tester.pumpAndSettle();
    expect(find.byType(EmployeeCard).hitTestable(), findsWidgets);

    // Departments tab.
    await tester.tap(find.text('Departments'));
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.textContaining('people ·'), findsWidgets);

    // Department card opens filtered directory.
    await tester.tap(find.textContaining('people ·').first);
    await tester.pumpAndSettle();
    expect(find.byType(EmployeeCard).hitTestable(), findsWidgets);
  });
}
