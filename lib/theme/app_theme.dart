import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(0xFF176A21);
  static const Color primaryDim = Color(0xFF025D16);
  static const Color primaryContainer = Color(0xFF9DF197);
  static const Color onPrimaryContainer = Color(0xFF005C15);
  static const Color onPrimary = Color(0xFFD1FFC8);

  static const Color secondary = Color(0xFF4953AC);
  static const Color secondaryContainer = Color(0xFFCBCEFF);
  static const Color onSecondaryContainer = Color(0xFF343D96);

  static const Color tertiary = Color(0xFF00656F);
  static const Color tertiaryContainer = Color(0xFF10EAFE);

  static const Color surface = Color(0xFFF8F5FB);
  static const Color onSurface = Color(0xFF2E2E32);
  static const Color onSurfaceVariant = Color(0xFF5C5B60);
  static const Color surfaceContainerHighest = Color(0xFFDEDCE3);
  static const Color surfaceContainerHigh = Color(0xFFE4E1E8);
  static const Color surfaceContainer = Color(0xFFEAE7EE);
  static const Color surfaceContainerLow = Color(0xFFF2EFF6);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);

  static const Color outline = Color(0xFF77767B);
  static const Color outlineVariant = Color(0xFFAEACB1);

  static const Color error = Color(0xFFB02500);
  static const Color errorContainer = Color(0xFFF95630);
  static const Color onError = Color(0xFFFFEFEC);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        error: AppColors.error,
      ),
      textTheme: GoogleFonts.interTextTheme().copyWith(
        headlineLarge: GoogleFonts.lexend(
          fontWeight: FontWeight.w900,
          color: AppColors.primaryDim,
          fontStyle: FontStyle.italic,
        ),
        headlineMedium: GoogleFonts.lexend(
          fontWeight: FontWeight.w700,
          color: AppColors.onSurface,
        ),
        titleLarge: GoogleFonts.lexend(
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
