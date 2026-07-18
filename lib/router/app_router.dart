import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/dashboard/dashboard_screen.dart';
import '../features/departments/department_screen.dart';
import '../features/employees/employee_details_screen.dart';
import '../features/employees/employee_list_screen.dart';
import 'app_shell.dart';

part 'app_router.g.dart';

final appRouter = GoRouter(
  routes: $appRoutes,
  initialLocation: '/dashboard',
);

@TypedStatefulShellRoute<AppShellRouteData>(
  branches: [
    TypedStatefulShellBranch<DashboardBranch>(
      routes: [TypedGoRoute<DashboardRoute>(path: '/dashboard')],
    ),
    TypedStatefulShellBranch<DepartmentsBranch>(
      routes: [TypedGoRoute<DepartmentListRoute>(path: '/departments')],
    ),
    TypedStatefulShellBranch<EmployeesBranch>(
      routes: [
        TypedGoRoute<EmployeeListRoute>(
          path: '/employees',
          routes: [TypedGoRoute<EmployeeDetailsRoute>(path: ':id')],
        ),
      ],
    ),
  ],
)
class AppShellRouteData extends StatefulShellRouteData {
  const AppShellRouteData();

  /// Cross-fades tab switches instead of the default hard cut. All branch
  /// navigators stay alive in a Stack, so tab state (scroll, filters,
  /// pushed details) survives switching.
  static Widget $navigatorContainerBuilder(BuildContext context,
          StatefulNavigationShell navigationShell, List<Widget> children) =>
      Stack(
        fit: StackFit.expand,
        children: [
          for (final (i, child) in children.indexed)
            _BranchView(
                active: i == navigationShell.currentIndex, child: child),
        ],
      );

  @override
  Widget builder(BuildContext context, GoRouterState state,
          StatefulNavigationShell navigationShell) =>
      AppShell(shell: navigationShell);
}

/// Fade + slight scale for one branch; inactive branches are non-interactive,
/// silent to semantics, and their tickers are paused.
class _BranchView extends StatelessWidget {
  const _BranchView({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 300);
    // Animations sit above TickerMode — inside it they would freeze the
    // moment the branch deactivates and the fade-out would never run.
    return IgnorePointer(
      ignoring: !active,
      child: ExcludeSemantics(
        excluding: !active,
        child: AnimatedOpacity(
          opacity: active ? 1 : 0,
          duration: duration,
          curve: Curves.easeOutCubic,
          child: AnimatedScale(
            scale: active ? 1 : 0.97,
            duration: duration,
            curve: Curves.easeOutCubic,
            child: TickerMode(enabled: active, child: child),
          ),
        ),
      ),
    );
  }
}

class EmployeesBranch extends StatefulShellBranchData {
  const EmployeesBranch();
}

class DepartmentsBranch extends StatefulShellBranchData {
  const DepartmentsBranch();
}

class DashboardBranch extends StatefulShellBranchData {
  const DashboardBranch();
}

class EmployeeListRoute extends GoRouteData with $EmployeeListRoute {
  const EmployeeListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const EmployeeListScreen();
}

class EmployeeDetailsRoute extends GoRouteData with $EmployeeDetailsRoute {
  const EmployeeDetailsRoute({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      EmployeeDetailsScreen(id: id);
}

class DepartmentListRoute extends GoRouteData with $DepartmentListRoute {
  const DepartmentListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const DepartmentScreen();
}

class DashboardRoute extends GoRouteData with $DashboardRoute {
  const DashboardRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const DashboardScreen();
}
