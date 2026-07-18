import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../models/department.dart';
import '../../services/employee_repository.dart';

part 'department_providers.g.dart';

@riverpod
Future<List<Department>> departments(Ref ref) =>
    ref.watch(employeeRepositoryProvider).fetchDepartments();
