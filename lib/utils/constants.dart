import 'package:flutter/material.dart';

/// Couleurs de l'application.
class AppColors {
  static const primary = Color(0xFF0D47A1);
  static const primaryLight = Color(0xFF1976D2);
  static const accent = Color(0xFFFF9800);
  static const background = Color(0xFFF4F7FB);
}

/// Constantes métier.
class AppConstants {
  static const reminderOffsetMinutes = 15;

  static const Map<String, String> dayTypes = {
    'ouvrable': 'Jour ouvrable',
    'samedi': 'Samedi',
    'dimanche': 'Dimanche',
    'ferie': 'Jour férié',
  };

  static const Map<String, String> directions = {
    'aller': 'Aller',
    'retour': 'Retour',
  };
}

/// Thème global (styles centralisés).
class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      secondary: AppColors.accent,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}
