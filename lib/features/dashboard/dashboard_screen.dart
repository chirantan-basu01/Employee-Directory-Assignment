import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/employee_card.dart';
import '../../core/widgets/skeleton.dart';
import '../../core/widgets/stat_card.dart';
import '../../models/dashboard_stats.dart';
import '../../router/app_router.dart';
import 'dashboard_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(dashboardStatsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: AsyncValueView(
        value: stats,
        onRetry: () => ref.invalidate(dashboardStatsProvider),
        skeleton: const _DashboardSkeleton(),
        data: (s) => Center(
          child: ConstrainedBox(
            // Dashboard reads best as a column; cap width on desktop.
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md + MediaQuery.paddingOf(context).bottom),
              children: [
                _StatRow(stats: s),
                const SizedBox(height: AppSpacing.lg),
                const _Section(title: 'Headcount by department'),
                _DepartmentDonutCard(byDepartment: s.byDepartment),
                const SizedBox(height: AppSpacing.lg),
                const _Section(title: 'Recent joiners'),
                for (final e in s.recentJoiners)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: EmployeeCard(
                      employee: e,
                      onTap: () => EmployeeDetailsRoute(id: e.id).go(context),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.stats});

  final DashboardStats stats;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (label, value, icon, color) in [
              (
                'Total employees',
                stats.total,
                Icons.people_alt_outlined,
                AppColors.ink
              ),
              ('Active', stats.active, Icons.task_alt, AppColors.active),
              (
                'On leave',
                stats.onLeave,
                Icons.beach_access_outlined,
                AppColors.onLeave
              ),
            ]) ...[
              if (label != 'Total employees')
                const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: StatCard(
                    label: label, value: '$value', icon: icon, color: color),
              ),
            ],
          ],
        ),
      );
}

class _Section extends StatelessWidget {
  const _Section({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Text(title, style: Theme.of(context).textTheme.titleLarge),
      );
}

/// Donut of headcount share per department, center shows the total.
/// Department identity = fixed hue (same map as everywhere in the app);
/// counts live in the legend, never on the slices.
class _DepartmentDonutCard extends StatefulWidget {
  const _DepartmentDonutCard({required this.byDepartment});

  final Map<String, int> byDepartment;

  @override
  State<_DepartmentDonutCard> createState() => _DepartmentDonutCardState();
}

class _DepartmentDonutCardState extends State<_DepartmentDonutCard> {
  int _touched = -1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entries = widget.byDepartment.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = entries.fold(0, (sum, e) => sum + e.value);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            SizedBox(
              width: 150,
              height: 150,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 48,
                      startDegreeOffset: -90,
                      pieTouchData: PieTouchData(
                        touchCallback: (event, response) => setState(() {
                          _touched = !event.isInterestedForInteractions
                              ? -1
                              : response?.touchedSection
                                      ?.touchedSectionIndex ??
                                  -1;
                        }),
                      ),
                      sections: [
                        for (final (i, e) in entries.indexed)
                          PieChartSectionData(
                            value: e.value.toDouble(),
                            color: AppColors.department(e.key),
                            radius: _touched == i ? 26 : 20,
                            showTitle: false,
                          ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('$total', style: theme.textTheme.headlineMedium),
                      Text('people', style: theme.textTheme.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                children: [
                  for (final (i, e) in entries.indexed)
                    _LegendRow(
                      name: e.key,
                      count: e.value,
                      share: e.value / total,
                      emphasized: _touched == i,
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

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.name,
    required this.count,
    required this.share,
    required this.emphasized,
  });

  final String name;
  final int count;
  final double share;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: AppColors.department(name),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: emphasized ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
          Text(
            '$count',
            style: theme.textTheme.bodySmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          SizedBox(
            width: 44,
            child: Text(
              '${(share * 100).round()}%',
              textAlign: TextAlign.end,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.outline),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardSkeleton extends StatelessWidget {
  const _DashboardSkeleton();

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: const [
          Row(
            children: [
              Expanded(child: SkeletonBox(height: 110, radius: 14)),
              SizedBox(width: AppSpacing.sm),
              Expanded(child: SkeletonBox(height: 110, radius: 14)),
              SizedBox(width: AppSpacing.sm),
              Expanded(child: SkeletonBox(height: 110, radius: 14)),
            ],
          ),
          SizedBox(height: AppSpacing.lg),
          SkeletonBox(height: 182, radius: 14),
          SizedBox(height: AppSpacing.lg),
          SkeletonCard(),
          SizedBox(height: AppSpacing.sm),
          SkeletonCard(),
        ],
      );
}
