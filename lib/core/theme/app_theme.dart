import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens — "staff register" visual identity.
///
/// Ink navy foundation, one hue per department (used consistently on avatar
/// rings, chips, and dashboard bars), Space Grotesk display over Inter body,
/// IBM Plex Mono for employee ID tags.
abstract final class AppColors {
  static const ink = Color(0xFF14213D);
  static const background = Color(0xFFF7F8FB);
  static const surface = Colors.white;
  static const active = Color(0xFF2E8B57);
  static const onLeave = Color(0xFFB8860B);

  static const departmentHues = <String, Color>{
    'Engineering': Color(0xFF3E5BBF),
    'Design': Color(0xFFC94F7C),
    // Teal chosen to pass the chart-palette checks (chroma floor, CVD
    // separation, 3:1 contrast on the light surface).
    'Product': Color(0xFF0D9488),
    'Marketing': Color(0xFFD97B29),
    'Sales': Color(0xFF4C9A52),
    'People Ops': Color(0xFF7B5FC0),
  };

  static Color department(String name) => departmentHues[name] ?? ink;
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.ink,
      surface: AppColors.surface,
    ),
    scaffoldBackgroundColor: AppColors.background,
  );

  final display = GoogleFonts.spaceGrotesk(color: AppColors.ink);
  final body = GoogleFonts.interTextTheme(base.textTheme);

  return base.copyWith(
    textTheme: body.copyWith(
      displaySmall: display.copyWith(fontSize: 36, fontWeight: FontWeight.w700),
      headlineMedium:
          display.copyWith(fontSize: 28, fontWeight: FontWeight.w700),
      headlineSmall: display.copyWith(fontSize: 24, fontWeight: FontWeight.w600),
      titleLarge: display.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: display.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
    ),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.ink,
      elevation: 0,
      centerTitle: false,
      titleTextStyle:
          display.copyWith(fontSize: 22, fontWeight: FontWeight.w700),
    ),
    cardTheme: const CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        side: BorderSide(color: Color(0xFFE3E6EE)),
      ),
      margin: EdgeInsets.zero,
    ),
    chipTheme: base.chipTheme.copyWith(
      shape: const StadiumBorder(side: BorderSide(color: Color(0xFFE3E6EE))),
      backgroundColor: AppColors.surface,
    ),
  );
}

/// Monospace style for employee ID tags — the register's "stamp".
TextStyle idTagStyle(BuildContext context, {Color? color}) =>
    GoogleFonts.ibmPlexMono(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
      color: color ?? Theme.of(context).colorScheme.outline,
    );
