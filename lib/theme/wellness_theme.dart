import 'package:flutter/material.dart';

// Light, calming palette
class WellnessColors {
  static const Color primary = Color(0xFF6B9E8B); // Soft sage green
  static const Color secondary = Color(0xFFC9ADA7); // Warm taupe
  static const Color accent = Color(0xFFE8D5C4); // Soft cream
  static const Color background = Color(0xFFFAF8F6); // Off-white
  static const Color surface = Color(0xFFFFFFFF); // Pure white
  static const Color textPrimary = Color(0xFF3A3A3A); // Soft black
  static const Color textSecondary = Color(0xFF888888); // Gray
  static const Color success = Color(0xFF9CAF88); // Muted green
  static const Color warning = Color(0xFFD4A574); // Soft orange
  static const Color error = Color(0xFFC9858A); // Muted red
}

class WellnessTheme {
  static ThemeData buildTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: WellnessColors.primary,
        background: WellnessColors.background,
        surface: WellnessColors.surface,
      ),
      scaffoldBackgroundColor: WellnessColors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: WellnessColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: WellnessColors.textPrimary),
        titleTextStyle: const TextStyle(
          color: WellnessColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w300,
          color: WellnessColors.textPrimary,
        ),
        displayMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: WellnessColors.textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: WellnessColors.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: WellnessColors.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: WellnessColors.textSecondary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WellnessColors.accent,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }
}
