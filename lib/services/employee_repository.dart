import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/network/api_client.dart';
import '../models/dashboard_stats.dart';
import '../models/department.dart';
import '../models/employee.dart';

part 'employee_repository.g.dart';

/// Single centralized API surface — every screen reads through here.
class EmployeeRepository {
  EmployeeRepository(this._dio);

  final Dio _dio;

  Future<List<Employee>> fetchEmployees() async {
    final res = await _dio.get<List<dynamic>>('/employees');
    return res.data!
        .map((e) => Employee.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Employee> fetchEmployee(String id) async {
    final res = await _dio.get<Map<String, dynamic>>('/employees/$id');
    return Employee.fromJson(res.data!);
  }

  Future<List<Department>> fetchDepartments() async {
    final res = await _dio.get<List<dynamic>>('/departments');
    return res.data!
        .map((e) => Department.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<DashboardStats> fetchDashboard() async {
    final res = await _dio.get<Map<String, dynamic>>('/dashboard');
    return DashboardStats.fromJson(res.data!);
  }
}

@Riverpod(keepAlive: true)
EmployeeRepository employeeRepository(Ref ref) =>
    EmployeeRepository(buildApiClient());
