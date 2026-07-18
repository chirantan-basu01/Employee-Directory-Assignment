import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'router/app_router.dart';

void main() => runApp(const ProviderScope(child: EmployeeDirectoryApp()));

class EmployeeDirectoryApp extends StatelessWidget {
  const EmployeeDirectoryApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        title: 'Employee Directory',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        routerConfig: appRouter,
      );
}
