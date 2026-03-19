import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_quest_app/core/theme/colors.dart';

class AppTypography {
  //! dark
  static TextTheme get darkTextTheme => TextTheme(
    titleLarge: GoogleFonts.inter(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: AppColors.darkForeground,
      letterSpacing: -0.5,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: AppColors.darkForeground,
    ),
    titleSmall: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: AppColors.darkForeground,
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      height: 1.5,
      color: AppColors.darkForeground,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      height: 1.4,
      color: AppColors.darkForeground,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: AppColors.darkMutedForeground,
    ),
  );

  //! light
  static TextTheme get lightTextTheme => TextTheme(
    titleLarge: GoogleFonts.inter(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: AppColors.lightForeground,
      letterSpacing: -0.5,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: AppColors.lightForeground,
    ),
    titleSmall: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: AppColors.lightForeground,
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      height: 1.5,
      color: AppColors.lightForeground,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      height: 1.4,
      color: AppColors.lightForeground,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: AppColors.lightMutedForeground,
    ),
  );
}
