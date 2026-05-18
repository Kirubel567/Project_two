import 'package:flutter/material.dart';

class AppTheme {
  static const Color deepSpace   = Color(0xFF0D0D1A);
  static const Color surfaceDark = Color(0xFF1A1A2E);
  static const Color accentCyan  = Color(0xFF00D4FF);
  static const Color accentGreen = Color(0xFF00E5A0);
  static const Color bgSurface   = Color(0xFFF5F6FA);
  static const Color bgCard      = Color(0xFFFFFFFF);
  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted     = Color(0xFF9CA3AF);
  static const Color borderLight   = Color(0xFFE5E7EB);
  static const Color dangerRed     = Color(0xFFEF4444);
  static const Color dangerLight   = Color(0xFFFEF2F2);
  static const Color dangerBorder  = Color(0xFFFECACA);

  static Color categoryColor(String cat) {
    switch (cat.toLowerCase()) {
      case 'laptop':   return const Color(0xFFEEF2FF);
      case 'phone':    return const Color(0xFFECFDF5);
      case 'tablet':   return const Color(0xFFFFF7ED);
      case 'wearable': return const Color(0xFFFDF2F8);
      default:         return const Color(0xFFF3F4F6);
    }
  }

  static Color categoryTextColor(String cat) {
    switch (cat.toLowerCase()) {
      case 'laptop':   return const Color(0xFF4F46E5);
      case 'phone':    return const Color(0xFF065F46);
      case 'tablet':   return const Color(0xFFC2410C);
      case 'wearable': return const Color(0xFFBE185D);
      default:         return const Color(0xFF374151);
    }
  }

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: bgSurface,
    colorScheme: ColorScheme.fromSeed(
      seedColor: surfaceDark,
      surface: bgSurface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceDark,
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderLight, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderLight, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: surfaceDark, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: dangerRed, width: 1),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: surfaceDark,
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
      backgroundColor: surfaceDark,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: CircleBorder(),
    ),
  );
}