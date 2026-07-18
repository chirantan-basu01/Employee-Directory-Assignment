import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/skeleton.dart';
import '../../models/department.dart';
import '../../router/app_router.dart';
import '../employees/employee_providers.dart';
import 'department_providers.dart';

class DepartmentScreen extends ConsumerWidget {
  const DepartmentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final departments = ref.watch(departmentsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Departments')),
      body: AsyncValueView(
        value: departments,
        onRetry: () => ref.invalidate(departmentsProvider),
        skeleton: _grid(context,
            itemCount: 6, itemBuilder: (_, _) => const SkeletonCard()),
        data: (list) => _grid(
          context,
          itemCount: list.length,
          itemBuilder: (context, i) => _DepartmentCard(department: list[i]),
        ),
      ),
    );
  }

  Widget _grid(
    BuildContext context, {
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  }) =>
      GridView.builder(
        padding: EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md,
            AppSpacing.md, AppSpacing.md + MediaQuery.paddingOf(context).bottom),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 420,
          mainAxisExtent: 150,
          crossAxisSpacing: AppSpacing.sm,
          mainAxisSpacing: AppSpacing.sm,
        ),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      );
}

class _DepartmentCard extends ConsumerWidget {
  const _DepartmentCard({required this.department});

  final Department department;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final color = AppColors.department(department.name);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          // Open the directory pre-filtered to this department.
          ref.read(departmentFilterProvider.notifier).set(department.name);
          const EmployeeListRoute().go(context);
        },
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 5,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(department.name, style: theme.textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${department.headcount} people · ${department.roles} roles',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      department.locations.join(' · '),
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.outline),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: theme.colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}
