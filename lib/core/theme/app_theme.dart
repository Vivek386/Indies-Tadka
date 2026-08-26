import 'package:flutter/material.dart';
import 'package:indies_tadka/core/constants/app_colors.dart';
import 'package:indies_tadka/core/constants/app_dimensions.dart';

abstract class AppTheme {
  AppTheme._();

  static ThemeData light = _build(
    brightness: Brightness.light,
    scaffold: AppColors.creamPaper,
    surface: AppColors.warmWhite,
    onSurface: AppColors.charcoalSmoke,
    secondaryText: AppColors.warmGrey600,
  );

  static ThemeData dark = _build(
    brightness: Brightness.dark,
    scaffold: AppColors.charcoalSmoke,
    surface: AppColors.charcoal800,
    onSurface: AppColors.offWhite,
    secondaryText: AppColors.ashGrey,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color scaffold,
    required Color surface,
    required Color onSurface,
    required Color secondaryText,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.saffron,
      brightness: brightness,
      primary: AppColors.saffron,
      secondary: AppColors.turmeric,
      surface: surface,
      error: AppColors.kokumPink,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffold,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: AppColors.saffron,
        unselectedItemColor: secondaryText,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.dark
            ? AppColors.charcoal700
            : AppColors.paleSand,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.md,
          vertical: AppDimensions.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          borderSide: const BorderSide(color: AppColors.saffron, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: onSurface,
        contentTextStyle: TextStyle(color: scaffold),
      ),
    );
  }
}
