import 'package:freezed_annotation/freezed_annotation.dart';

import 'employee.dart';

part 'dashboard_stats.freezed.dart';
part 'dashboard_stats.g.dart';

@freezed
abstract class DashboardStats with _$DashboardStats {
  const factory DashboardStats({
    required int total,
    required int active,
    required int onLeave,
    required Map<String, int> byDepartment,
    required List<Employee> recentJoiners,
  }) = _DashboardStats;

  factory DashboardStats.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsFromJson(json);
}
