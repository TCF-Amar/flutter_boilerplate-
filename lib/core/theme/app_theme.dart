// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

abstract class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      dividerColor: AppColors.divider,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        primaryContainer: AppColors.primaryLight,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        error: AppColors.error,
        onError: AppColors.onError,
        background: AppColors.background,
        onBackground: AppColors.onBackground,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
      ),
      textTheme: TextTheme(
        displayLarge: AppTextStyles.displayLarge.withColor(AppColors.textPrimary),
        displayMedium: AppTextStyles.displayMedium.withColor(AppColors.textPrimary),
        displaySmall: AppTextStyles.displaySmall.withColor(AppColors.textPrimary),
        headlineLarge: AppTextStyles.headlineLarge.withColor(AppColors.textPrimary),
        headlineMedium: AppTextStyles.headlineMedium.withColor(AppColors.textPrimary),
        headlineSmall: AppTextStyles.headlineSmall.withColor(AppColors.textPrimary),
        titleLarge: AppTextStyles.titleLarge.withColor(AppColors.textPrimary),
        titleMedium: AppTextStyles.titleMedium.withColor(AppColors.textPrimary),
        titleSmall: AppTextStyles.titleSmall.withColor(AppColors.textSecondary),
        bodyLarge: AppTextStyles.bodyLarge.withColor(AppColors.textPrimary),
        bodyMedium: AppTextStyles.bodyMedium.withColor(AppColors.textPrimary),
        bodySmall: AppTextStyles.bodySmall.withColor(AppColors.textSecondary),
        labelLarge: AppTextStyles.labelLarge.withColor(AppColors.textPrimary),
        labelMedium: AppTextStyles.labelMedium.withColor(AppColors.textSecondary),
        labelSmall: AppTextStyles.labelSmall.withColor(AppColors.textDisabled),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        titleTextStyle: AppTextStyles.titleLarge.withColor(AppColors.onPrimary),
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.onPrimary),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.primary),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.primary),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.onPrimary),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        labelStyle: AppTextStyles.bodyMedium.withColor(AppColors.textSecondary),
        hintStyle: AppTextStyles.bodyMedium.withColor(AppColors.textDisabled),
        errorStyle: AppTextStyles.bodySmall.withColor(AppColors.error),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.cardBackground,
        elevation: 2,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: AppTextStyles.labelSmall.withColor(AppColors.primary),
        unselectedLabelStyle: AppTextStyles.labelSmall.withColor(AppColors.textSecondary),
        elevation: 8,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primaryLight.withOpacity(0.2),
        labelTextStyle: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppTextStyles.labelSmall.withColor(AppColors.primary);
          }
          return AppTextStyles.labelSmall.withColor(AppColors.textSecondary);
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.textPrimary,
        contentTextStyle: AppTextStyles.bodyMedium.withColor(AppColors.textInverse),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        titleTextStyle: AppTextStyles.titleLarge.withColor(AppColors.textPrimary),
        contentTextStyle: AppTextStyles.bodyMedium.withColor(AppColors.textSecondary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.background,
        disabledColor: AppColors.shimmerBase,
        selectedColor: AppColors.primary,
        secondarySelectedColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        labelStyle: AppTextStyles.labelMedium.withColor(AppColors.textPrimary),
        secondaryLabelStyle: AppTextStyles.labelMedium.withColor(AppColors.onPrimary),
        brightness: Brightness.light,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryLight,
      scaffoldBackgroundColor: AppColors.onBackground, // Dark grey background
      dividerColor: AppColors.border,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryLight,
        primaryContainer: AppColors.primaryDark,
        onPrimary: AppColors.primaryDark,
        secondary: AppColors.secondary,
        error: AppColors.error,
        onError: AppColors.onError,
        background: AppColors.onBackground,
        onBackground: AppColors.background,
        surface: AppColors.onBackground,
        onSurface: AppColors.textInverse,
      ),
      textTheme: TextTheme(
        displayLarge: AppTextStyles.displayLarge.withColor(AppColors.textInverse),
        displayMedium: AppTextStyles.displayMedium.withColor(AppColors.textInverse),
        displaySmall: AppTextStyles.displaySmall.withColor(AppColors.textInverse),
        headlineLarge: AppTextStyles.headlineLarge.withColor(AppColors.textInverse),
        headlineMedium: AppTextStyles.headlineMedium.withColor(AppColors.textInverse),
        headlineSmall: AppTextStyles.headlineSmall.withColor(AppColors.textInverse),
        titleLarge: AppTextStyles.titleLarge.withColor(AppColors.textInverse),
        titleMedium: AppTextStyles.titleMedium.withColor(AppColors.textInverse),
        titleSmall: AppTextStyles.titleSmall.withColor(AppColors.textDisabled),
        bodyLarge: AppTextStyles.bodyLarge.withColor(AppColors.textInverse),
        bodyMedium: AppTextStyles.bodyMedium.withColor(AppColors.textInverse),
        bodySmall: AppTextStyles.bodySmall.withColor(AppColors.textDisabled),
        labelLarge: AppTextStyles.labelLarge.withColor(AppColors.textInverse),
        labelMedium: AppTextStyles.labelMedium.withColor(AppColors.textDisabled),
        labelSmall: AppTextStyles.labelSmall.withColor(AppColors.textDisabled),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.textInverse,
        titleTextStyle: AppTextStyles.titleLarge.withColor(AppColors.textInverse),
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.primaryDark,
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.primaryDark),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryLight,
          side: const BorderSide(color: AppColors.primaryLight),
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.primaryLight),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryLight,
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.primaryLight),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.primaryDark,
          textStyle: AppTextStyles.labelLarge.withColor(AppColors.primaryDark),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.onBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        labelStyle: AppTextStyles.bodyMedium.withColor(AppColors.textDisabled),
        hintStyle: AppTextStyles.bodyMedium.withColor(AppColors.textDisabled),
        errorStyle: AppTextStyles.bodySmall.withColor(AppColors.error),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.onBackground,
        elevation: 2,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.onBackground,
        selectedItemColor: AppColors.primaryLight,
        unselectedItemColor: AppColors.textDisabled,
        selectedLabelStyle: AppTextStyles.labelSmall.withColor(AppColors.primaryLight),
        unselectedLabelStyle: AppTextStyles.labelSmall.withColor(AppColors.textDisabled),
        elevation: 8,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.onBackground,
        indicatorColor: AppColors.primaryDark.withOpacity(0.5),
        labelTextStyle: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppTextStyles.labelSmall.withColor(AppColors.primaryLight);
          }
          return AppTextStyles.labelSmall.withColor(AppColors.textDisabled);
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surface,
        contentTextStyle: AppTextStyles.bodyMedium.withColor(AppColors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.onBackground,
        titleTextStyle: AppTextStyles.titleLarge.withColor(AppColors.textInverse),
        contentTextStyle: AppTextStyles.bodyMedium.withColor(AppColors.textDisabled),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.onBackground,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.onBackground,
        disabledColor: AppColors.shimmerBase,
        selectedColor: AppColors.primaryLight,
        secondarySelectedColor: AppColors.primaryLight,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        labelStyle: AppTextStyles.labelMedium.withColor(AppColors.textInverse),
        secondaryLabelStyle: AppTextStyles.labelMedium.withColor(AppColors.primaryDark),
        brightness: Brightness.dark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryLight,
        foregroundColor: AppColors.primaryDark,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
