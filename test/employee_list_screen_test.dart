import 'dart:async';

import 'package:employee_directory/core/widgets/employee_card.dart';
import 'package:employee_directory/core/widgets/skeleton.dart';
import 'package:employee_directory/features/employees/employee_list_screen.dart';
import 'package:employee_directory/features/employees/employee_providers.dart';
import 'package:employee_directory/models/employee.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _employees = [
  Employee(
    id: 'EMP-001',
    name: 'Alice Sharma',
    email: 'alice@x.com',
    phone: '+91 9800000000',
    department: 'Engineering',
    role: 'Software Engineer',
    location: 'Kolkata',
    joinDate: DateTime(2023, 3, 1),
    status: EmployeeStatus.active,
  ),
  Employee(
    id: 'EMP-002',
    name: 'Bob Mehta',
    email: 'bob@x.com',
    phone: '+91 9800000001',
    department: 'Sales',
    role: 'Account Executive',
    location: 'Mumbai',
    joinDate: DateTime(2024, 7, 15),
    status: EmployeeStatus.onLeave,
  ),
];

Widget _app(Completer<List<Employee>> data) => ProviderScope(
      overrides: [employeesProvider.overrideWith((ref) => data.future)],
      child: const MaterialApp(home: EmployeeListScreen()),
    );

void main() {
  testWidgets('shows skeleton while loading, cards after data arrives',
      (tester) async {
    final data = Completer<List<Employee>>();
    await tester.pumpWidget(_app(data));

    expect(find.byType(SkeletonCard), findsWidgets);
    expect(find.byType(EmployeeCard), findsNothing);

    data.complete(_employees);
    await tester.pumpAndSettle();

    expect(find.byType(SkeletonCard), findsNothing);
    expect(find.byType(EmployeeCard), findsNWidgets(2));
    expect(find.text('Alice Sharma'), findsOneWidget);
  });

  testWidgets('search narrows the grid and empty state clears filters',
      (tester) async {
    final data = Completer<List<Employee>>()..complete(_employees);
    await tester.pumpWidget(_app(data));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(SearchBar), 'alice');
    await tester.pumpAndSettle();
    expect(find.byType(EmployeeCard), findsOneWidget);

    await tester.enterText(find.byType(SearchBar), 'zzz');
    await tester.pumpAndSettle();
    expect(find.byType(EmployeeCard), findsNothing);
    expect(find.text('No employees match'), findsOneWidget);

    await tester.tap(find.text('Clear search and filters'));
    await tester.pumpAndSettle();
    expect(find.byType(EmployeeCard), findsNWidgets(2));
  });
}
