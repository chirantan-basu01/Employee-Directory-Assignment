import 'package:flutter/material.dart';

import '../../models/employee.dart';
import '../theme/app_theme.dart';
import 'employee_avatar.dart';

/// Directory card: avatar with department ring, name, role, mono ID stamp,
/// and a status dot. Tappable everywhere it appears.
class EmployeeCard extends StatelessWidget {
  const EmployeeCard({super.key, required this.employee, this.onTap});

  final Employee employee;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              EmployeeAvatar(
                  name: employee.name, department: employee.department),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            employee.name,
                            style: theme.textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        _StatusDot(status: employee.status),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${employee.role} · ${employee.department}',
                      style: theme.textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(employee.id, style: idTagStyle(context)),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.status});

  final EmployeeStatus status;

  @override
  Widget build(BuildContext context) {
    final active = status == EmployeeStatus.active;
    return Tooltip(
      message: active ? 'Active' : 'On leave',
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? AppColors.active : AppColors.onLeave,
        ),
      ),
    );
  }
}
