import 'package:employee_directory/features/employees/employee_providers.dart';
import 'package:employee_directory/models/employee.dart';
import 'package:flutter_test/flutter_test.dart';

Employee emp(
  String name, {
  String department = 'Engineering',
  String role = 'Software Engineer',
  String email = '',
  DateTime? joined,
}) =>
    Employee(
      id: 'EMP-${name.hashCode % 1000}',
      name: name,
      email: email.isEmpty ? '${name.toLowerCase()}@x.com' : email,
      phone: '',
      department: department,
      role: role,
      location: 'Remote',
      joinDate: joined ?? DateTime(2020),
      status: EmployeeStatus.active,
    );

void main() {
  final people = [
    emp('Charlie', department: 'Design', joined: DateTime(2024, 5, 1)),
    emp('Alice', role: 'QA Engineer', joined: DateTime(2022, 1, 1)),
    emp('Bob', department: 'Sales', joined: DateTime(2026, 2, 1)),
  ];

  test('search matches name, role, and email case-insensitively', () {
    expect(applyEmployeeFilters(people, query: 'ALICE').single.name, 'Alice');
    expect(applyEmployeeFilters(people, query: 'qa eng').single.name, 'Alice');
    expect(applyEmployeeFilters(people, query: 'bob@x').single.name, 'Bob');
    expect(applyEmployeeFilters(people, query: 'nobody'), isEmpty);
  });

  test('department filter narrows results', () {
    expect(applyEmployeeFilters(people, department: 'Sales').single.name, 'Bob');
    expect(applyEmployeeFilters(people, department: null), hasLength(3));
  });

  test('search and filter combine', () {
    expect(
        applyEmployeeFilters(people, query: 'alice', department: 'Sales'),
        isEmpty);
  });

  test('sorts by name, department, and newest join date', () {
    expect(applyEmployeeFilters(people, sort: EmployeeSort.name).map((e) => e.name),
        ['Alice', 'Bob', 'Charlie']);
    expect(
        applyEmployeeFilters(people, sort: EmployeeSort.department)
            .map((e) => e.department),
        ['Design', 'Engineering', 'Sales']);
    expect(
        applyEmployeeFilters(people, sort: EmployeeSort.newest)
            .map((e) => e.name),
        ['Bob', 'Charlie', 'Alice']);
  });
}
