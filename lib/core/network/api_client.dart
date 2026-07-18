import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

/// Mock API served from the bundled JSON asset with simulated latency, so the
/// app exercises a real HTTP client, loading states, and error paths without
/// a backend. Swap [MockApiInterceptor] for a real `baseUrl` to go live.
Dio buildApiClient() =>
    Dio(BaseOptions(baseUrl: 'https://mock.local/api'))
      ..interceptors.add(MockApiInterceptor());

class MockApiInterceptor extends Interceptor {
  MockApiInterceptor({this.latency});

  /// Fixed latency for tests; random 500–900 ms otherwise (keeps skeletons visible).
  final Duration? latency;

  /// Flip to demo the error/retry UI.
  static bool failNextRequest = false;

  final _random = Random();

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    await Future<void>.delayed(
        latency ?? Duration(milliseconds: 500 + _random.nextInt(400)));

    if (failNextRequest) {
      failNextRequest = false;
      return handler.reject(DioException.connectionError(
          requestOptions: options, reason: 'Simulated network failure'));
    }

    final raw = await rootBundle.loadString('assets/mock_data/employees.json');
    final employees = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();

    final data = switch (options.path) {
      '/employees' => employees,
      '/departments' => _departments(employees),
      '/dashboard' => _dashboard(employees),
      final p when p.startsWith('/employees/') =>
        employees.where((e) => e['id'] == p.split('/').last).firstOrNull,
      _ => null,
    };

    if (data == null) {
      return handler.reject(DioException.badResponse(
        statusCode: 404,
        requestOptions: options,
        response: Response(requestOptions: options, statusCode: 404),
      ));
    }
    handler.resolve(
        Response(requestOptions: options, statusCode: 200, data: data));
  }

  List<Map<String, dynamic>> _departments(List<Map<String, dynamic>> emps) {
    final names = emps.map((e) => e['department'] as String).toSet().toList()
      ..sort();
    return [
      for (final name in names)
        () {
          final members =
              emps.where((e) => e['department'] == name).toList();
          return {
            'name': name,
            'headcount': members.length,
            'roles': members.map((e) => e['role']).toSet().length,
            'locations':
                members.map((e) => e['location'] as String).toSet().toList()
                  ..sort(),
          };
        }(),
    ];
  }

  Map<String, dynamic> _dashboard(List<Map<String, dynamic>> emps) {
    final byDepartment = <String, int>{};
    for (final e in emps) {
      byDepartment.update(e['department'] as String, (c) => c + 1,
          ifAbsent: () => 1);
    }
    final sorted = [...emps]..sort((a, b) =>
        (b['joinDate'] as String).compareTo(a['joinDate'] as String));
    return {
      'total': emps.length,
      'active': emps.where((e) => e['status'] == 'active').length,
      'onLeave': emps.where((e) => e['status'] == 'onLeave').length,
      'byDepartment': byDepartment,
      'recentJoiners': sorted.take(5).toList(),
    };
  }
}
