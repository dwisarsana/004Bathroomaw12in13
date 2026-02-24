import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  static final TextStyle headingLarge = GoogleFonts.cormorantGaramond(
    fontSize: 32,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static final TextStyle headingMedium = GoogleFonts.cormorantGaramond(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 0.0,
  );

  static final TextStyle bodyLarge = GoogleFonts.lato(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.6,
    letterSpacing: 0.5,
  );

  static final TextStyle bodyMedium = GoogleFonts.lato(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0.2,
  );

  static final TextStyle caption = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    height: 1.4,
    letterSpacing: 1.0,
  );

  // Helper to get text theme
  static TextTheme getTextTheme(bool isDark) {
    Color primaryColor = isDark ? AppColors.textLight : AppColors.textDark;
    Color mutedColor = AppColors.textMuted;

    return TextTheme(
      displayLarge: headingLarge.copyWith(color: primaryColor),
      displayMedium: headingMedium.copyWith(color: primaryColor),
      bodyLarge: bodyLarge.copyWith(color: primaryColor),
      bodyMedium: bodyMedium.copyWith(color: primaryColor),
      labelSmall: caption.copyWith(color: mutedColor),
    );
  }
}
