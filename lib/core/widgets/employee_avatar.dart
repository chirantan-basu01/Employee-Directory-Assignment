import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Initials avatar ringed in the employee's department hue.
class EmployeeAvatar extends StatelessWidget {
  const EmployeeAvatar({
    super.key,
    required this.name,
    required this.department,
    this.radius = 24,
  });

  final String name;
  final String department;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.department(department);
    final initials = name
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0])
        .join()
        .toUpperCase();
    return Container(
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
      ),
      child: CircleAvatar(
        radius: radius - 5,
        backgroundColor: color.withValues(alpha: 0.12),
        child: Text(
          initials,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w700,
            fontSize: radius * 0.55,
          ),
        ),
      ),
    );
  }
}
