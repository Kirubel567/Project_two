import 'package:flutter/material.dart';

class AppTheme {
  // Core palette — warm off-white background, deep charcoal header
  static const Color bgSurface    = Color(0xFFF8F8F8);
  static const Color bgCard       = Color(0xFFFFFFFF);
  static const Color headerDark   = Color(0xFF1C1C1E);
  static const Color accentAmber  = Color(0xFFF59E0B);
  static const Color accentRed    = Color(0xFFEF4444);

  // Text
  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted     = Color(0xFF9CA3AF);

  // Borders & utility
  static const Color borderLight  = Color(0xFFE5E7EB);
  static const Color dangerRed    = Color(0xFFEF4444);
  static const Color dangerLight  = Color(0xFFFEF2F2);
  static const Color dangerBorder = Color(0xFFFECACA);

  // Category chip colors
  static Color categoryBg(String cat) {
    switch (cat.toLowerCase()) {
      case "electronics":      return const Color(0xFFEFF6FF);
      case "jewelery":         return const Color(0xFFFDF4FF);
      case "men's clothing":   return const Color(0xFFECFDF5);
      case "women's clothing": return const Color(0xFFFFF1F2);
      default:                 return const Color(0xFFF3F4F6);
    }
  }

  static Color categoryText(String cat) {
    switch (cat.toLowerCase()) {
      case "electronics":      return const Color(0xFF1D4ED8);
      case "jewelery":         return const Color(0xFF7C3AED);
      case "men's clothing":   return const Color(0xFF065F46);
      case "women's clothing": return const Color(0xFFBE123C);
      default:                 return const Color(0xFF374151);
    }
  }

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: bgSurface,
    colorScheme: ColorScheme.fromSeed(
      seedColor: headerDark,
      surface: bgSurface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: headerDark,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            const BorderSide(color: borderLight, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            const BorderSide(color: borderLight, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            const BorderSide(color: headerDark, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            const BorderSide(color: dangerRed, width: 1),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: headerDark,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: headerDark,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: CircleBorder(),
    ),
  );
}