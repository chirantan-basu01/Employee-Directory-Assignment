import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/employee_card.dart';
import '../../core/widgets/skeleton.dart';
import '../../router/app_router.dart';
import 'employee_providers.dart';

class EmployeeListScreen extends ConsumerWidget {
  const EmployeeListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final employees = ref.watch(filteredEmployeesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee directory'),
        actions: [
          _SortMenu(
            current: ref.watch(sortOptionProvider),
            onChanged: ref.read(sortOptionProvider.notifier).set,
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: SearchBar(
              hintText: 'Search by name, role, or email',
              leading: const Icon(Icons.search),
              elevation: const WidgetStatePropertyAll(0),
              backgroundColor: const WidgetStatePropertyAll(AppColors.surface),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFE3E6EE)),
              )),
              onChanged: ref.read(searchQueryProvider.notifier).set,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          const _DepartmentChips(),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: AsyncValueView(
              value: employees,
              onRetry: () => ref.invalidate(employeesProvider),
              skeleton: _grid(
                context,
                itemCount: 8,
                itemBuilder: (_, _) => const SkeletonCard(),
              ),
              data: (list) => list.isEmpty
                  ? _EmptyState(onClear: () {
                      ref.read(searchQueryProvider.notifier).set('');
                      ref.read(departmentFilterProvider.notifier).set(null);
                    })
                  : _grid(
                      context,
                      itemCount: list.length,
                      itemBuilder: (context, i) => EmployeeCard(
                        employee: list[i],
                        onTap: () =>
                            EmployeeDetailsRoute(id: list[i].id).go(context),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  /// Responsive: column on phones, 2–3 columns on wide layouts.
  Widget _grid(
    BuildContext context, {
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  }) =>
      GridView.builder(
        // Clear the floating nav pill (extendBody puts it in view padding).
        padding: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md,
            AppSpacing.lg + MediaQuery.paddingOf(context).bottom),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 460,
          mainAxisExtent: 84,
          crossAxisSpacing: AppSpacing.sm,
          mainAxisSpacing: AppSpacing.sm,
        ),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      );
}

class _DepartmentChips extends ConsumerWidget {
  const _DepartmentChips();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(departmentFilterProvider);
    // ponytail: chip list comes from the design-token map, not the API —
    // derive from /departments if department names ever become dynamic.
    final departments = AppColors.departmentHues.keys;
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: FilterChip(
              label: const Text('All'),
              selected: selected == null,
              onSelected: (_) =>
                  ref.read(departmentFilterProvider.notifier).set(null),
            ),
          ),
          for (final dept in departments)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: FilterChip(
                label: Text(dept),
                selected: selected == dept,
                selectedColor:
                    AppColors.department(dept).withValues(alpha: 0.15),
                checkmarkColor: AppColors.department(dept),
                onSelected: (on) => ref
                    .read(departmentFilterProvider.notifier)
                    .set(on ? dept : null),
              ),
            ),
        ],
      ),
    );
  }
}

class _SortMenu extends StatelessWidget {
  const _SortMenu({required this.current, required this.onChanged});

  final EmployeeSort current;
  final ValueChanged<EmployeeSort> onChanged;

  @override
  Widget build(BuildContext context) => PopupMenuButton<EmployeeSort>(
        icon: const Icon(Icons.sort),
        tooltip: 'Sort',
        initialValue: current,
        onSelected: onChanged,
        itemBuilder: (context) => [
          for (final sort in EmployeeSort.values)
            PopupMenuItem(value: sort, child: Text(sort.label)),
        ],
      );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.person_search, size: 40),
            const SizedBox(height: AppSpacing.sm),
            Text('No employees match',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton(
                onPressed: onClear, child: const Text('Clear search and filters')),
          ],
        ),
      );
}
