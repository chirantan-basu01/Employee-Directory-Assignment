import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../models/employee.dart';
import '../../services/employee_repository.dart';

part 'employee_providers.g.dart';

enum EmployeeSort {
  name('Name A–Z'),
  department('Department'),
  newest('Newest first');

  const EmployeeSort(this.label);
  final String label;
}

@riverpod
Future<List<Employee>> employees(Ref ref) =>
    ref.watch(employeeRepositoryProvider).fetchEmployees();

@riverpod
Future<Employee> employeeDetails(Ref ref, String id) =>
    ref.watch(employeeRepositoryProvider).fetchEmployee(id);

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void set(String value) => state = value;
}

/// null = all departments.
@riverpod
class DepartmentFilter extends _$DepartmentFilter {
  @override
  String? build() => null;

  void set(String? department) => state = department;
}

@riverpod
class SortOption extends _$SortOption {
  @override
  EmployeeSort build() => EmployeeSort.name;

  void set(EmployeeSort sort) => state = sort;
}

@riverpod
Future<List<Employee>> filteredEmployees(Ref ref) async {
  final all = await ref.watch(employeesProvider.future);
  return applyEmployeeFilters(
    all,
    query: ref.watch(searchQueryProvider),
    department: ref.watch(departmentFilterProvider),
    sort: ref.watch(sortOptionProvider),
  );
}

/// Pure filtering/sorting — unit-tested directly.
List<Employee> applyEmployeeFilters(
  List<Employee> employees, {
  String query = '',
  String? department,
  EmployeeSort sort = EmployeeSort.name,
}) {
  final q = query.trim().toLowerCase();
  final result = employees.where((e) {
    if (department != null && e.department != department) return false;
    if (q.isEmpty) return true;
    return e.name.toLowerCase().contains(q) ||
        e.role.toLowerCase().contains(q) ||
        e.email.toLowerCase().contains(q);
  }).toList();

  switch (sort) {
    case EmployeeSort.name:
      result.sort((a, b) => a.name.compareTo(b.name));
    case EmployeeSort.department:
      result.sort((a, b) {
        final byDept = a.department.compareTo(b.department);
        return byDept != 0 ? byDept : a.name.compareTo(b.name);
      });
    case EmployeeSort.newest:
      result.sort((a, b) => b.joinDate.compareTo(a.joinDate));
  }
  return result;
}
