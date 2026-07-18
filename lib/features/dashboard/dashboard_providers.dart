import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../models/dashboard_stats.dart';
import '../../services/employee_repository.dart';

part 'dashboard_providers.g.dart';

@riverpod
Future<DashboardStats> dashboardStats(Ref ref) =>
    ref.watch(employeeRepositoryProvider).fetchDashboard();
