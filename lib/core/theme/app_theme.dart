import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFFF6F6F8);
  static const surface = Colors.white;
  static const headerBackground = Color(0xFF14161B);
  static const headerSearchField = Color(0xFF24262C);
  static const headerSearchIcon = Color(0xFF8A8E96);

  static const textPrimary = Color(0xFF14161B);
  static const textSecondary = Color(0xFF7A7E86);
  static const textOnDark = Colors.white;

  static const chipBackground = Color(0xFFFFFFFF);
  static const chipBorder = Color(0xFFE6E7EB);
  static const chipSelected = Color(0xFF14161B);

  static const badgeBackground = Color(0xFFF1F2F4);
  static const cardBorder = Color(0xFFEBECEF);
  static const sectionLabel = Color(0xFF8A8E96);
}

class AppTheme {
  static ThemeData light() {
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.headerBackground,
        brightness: Brightness.light,
        surface: AppColors.surface,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
    );

    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      titleLarge: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.textOnDark,
        letterSpacing: -0.2,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: -0.1,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.sectionLabel,
        letterSpacing: 1.2,
      ),
    );

    return base.copyWith(
      textTheme: textTheme,
      splashFactory: InkRipple.splashFactory,
    );
  }
}
