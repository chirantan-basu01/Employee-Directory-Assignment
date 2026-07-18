import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/employee_avatar.dart';
import '../../core/widgets/skeleton.dart';
import '../../models/employee.dart';
import '../../router/app_router.dart';
import 'employee_providers.dart';

class EmployeeDetailsScreen extends ConsumerWidget {
  const EmployeeDetailsScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final employee = ref.watch(employeeDetailsProvider(id));

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: AsyncValueView(
        value: employee,
        onRetry: () => ref.invalidate(employeeDetailsProvider(id)),
        skeleton: const _DetailsSkeleton(),
        data: (e) => ListView(
          padding: EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md,
              AppSpacing.md, AppSpacing.md + MediaQuery.paddingOf(context).bottom),
          children: [
            _Header(employee: e),
            const SizedBox(height: AppSpacing.md),
            Card(
              child: Column(
                children: [
                  _InfoTile(
                      icon: Icons.mail_outline, label: 'Email', value: e.email),
                  _InfoTile(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: e.phone),
                  _InfoTile(
                      icon: Icons.place_outlined,
                      label: 'Location',
                      value: e.location),
                  _InfoTile(
                      icon: Icons.event_outlined,
                      label: 'Joined',
                      value: formatDate(e.joinDate)),
                  _InfoTile(
                    icon: Icons.badge_outlined,
                    label: 'Status',
                    value:
                        e.status == EmployeeStatus.active ? 'Active' : 'On leave',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.employee});

  final Employee employee;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final deptColor = AppColors.department(employee.department);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            EmployeeAvatar(
                name: employee.name,
                department: employee.department,
                radius: 40),
            const SizedBox(height: AppSpacing.md),
            Text(employee.name, style: theme.textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.xs),
            Text(employee.role, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(employee.id, style: idTagStyle(context)),
            const SizedBox(height: AppSpacing.md),
            ActionChip(
              label: Text(employee.department),
              labelStyle: TextStyle(color: deptColor),
              side: BorderSide(color: deptColor),
              onPressed: () {
                // Jump to the directory pre-filtered to this department.
                ref
                    .read(departmentFilterProvider.notifier)
                    .set(employee.department);
                const EmployeeListRoute().go(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile(
      {required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => ListTile(
        leading: Icon(icon),
        title: Text(label, style: Theme.of(context).textTheme.bodySmall),
        subtitle: Text(value, style: Theme.of(context).textTheme.bodyLarge),
      );
}

class _DetailsSkeleton extends StatelessWidget {
  const _DetailsSkeleton();

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: const [
          Card(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  SkeletonBox(width: 80, height: 80, radius: 40),
                  SizedBox(height: AppSpacing.md),
                  SkeletonBox(width: 160, height: 18),
                  SizedBox(height: AppSpacing.sm),
                  SkeletonBox(width: 100),
                ],
              ),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          SkeletonCard(),
          SizedBox(height: AppSpacing.sm),
          SkeletonCard(),
        ],
      );
}
