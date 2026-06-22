// lib/theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const black = Color(0xFF111111);
  static const white = Color(0xFFFFFFFF);
  static const gray100 = Color(0xFFF7F7F5);
  static const gray200 = Color(0xFFE2E2E2);
  static const gray500 = Color(0xFF888888);
  static const gray700 = Color(0xFF444444);
  static const accent = Color(0xFF8B0000);
  static const accentLight = Color(0xFFFDF0F0);
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.black,
      primary: AppColors.black,
      secondary: AppColors.accent,
      surface: AppColors.white,
    ),
    scaffoldBackgroundColor: AppColors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.black,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: GoogleFonts.playfairDisplay(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.black,
      ),
    ),
    textTheme: TextTheme(
      // Article headline
      headlineLarge: GoogleFonts.playfairDisplay(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.black,
        height: 1.15,
      ),
      // Section headline
      headlineMedium: GoogleFonts.playfairDisplay(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.black,
        height: 1.2,
      ),
      // Card headline
      titleLarge: GoogleFonts.playfairDisplay(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.black,
        height: 1.25,
      ),
      // Small headline
      titleMedium: GoogleFonts.playfairDisplay(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.black,
        height: 1.25,
      ),
      // Body
      bodyLarge: GoogleFonts.lora(
        fontSize: 17,
        color: AppColors.black,
        height: 1.7,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        color: AppColors.gray700,
        height: 1.5,
      ),
      // Captions / meta
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        color: AppColors.gray500,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
        color: AppColors.gray500,
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.gray200,
      thickness: 0.5,
      space: 0,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.black,
      unselectedItemColor: AppColors.gray500,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),
  );
}
