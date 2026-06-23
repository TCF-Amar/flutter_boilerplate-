// lib/core/constants/app_colors.dart
import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9E9AFF);
  static const Color primaryDark = Color(0xFF3F37C9);
  static const Color secondary = Color(0xFF4895EF);
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFE63946);
  static const Color success = Color(0xFF2A9D8F);
  static const Color warning = Color(0xFFE9C46A);
  static const Color info = Color(0xFF457B9D);

  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF212529);
  static const Color onSurface = Color(0xFF212529);
  static const Color onError = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF212529);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textDisabled = Color(0xFFADB5BD);
  static const Color textInverse = Color(0xFFFFFFFF);

  static const Color divider = Color(0xFFDEE2E6);
  static const Color border = Color(0xFFCED4DA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color overlay = Color(0x99000000);

  static MaterialColor generateMaterialColor(Color color) {
    return MaterialColor(color.value, {
      50: _tintColor(color, 0.9),
      100: _tintColor(color, 0.8),
      200: _tintColor(color, 0.6),
      300: _tintColor(color, 0.4),
      400: _tintColor(color, 0.2),
      500: color,
      600: _shadeColor(color, 0.1),
      700: _shadeColor(color, 0.2),
      800: _shadeColor(color, 0.3),
      900: _shadeColor(color, 0.4),
    });
  }

  static Color _tintColor(Color color, double factor) => Color.fromRGBO(
        color.red + ((255 - color.red) * factor).round(),
        color.green + ((255 - color.green) * factor).round(),
        color.blue + ((255 - color.blue) * factor).round(),
        1.0,
      );

  static Color _shadeColor(Color color, double factor) => Color.fromRGBO(
        (color.red * (1.0 - factor)).round(),
        (color.green * (1.0 - factor)).round(),
        (color.blue * (1.0 - factor)).round(),
        1.0,
      );
}
