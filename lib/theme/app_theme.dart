import 'package:beginner_proj/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData appTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      secondary: AppColors.secondary,
      onSecondary: AppColors.white,
      error: AppColors.lightRed,
      onError: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.white,
      background: AppColors.background,
      onBackground: AppColors.white,
      primaryContainer: AppColors.secondary,
      secondaryContainer: AppColors.lightPurple,
    ),
    focusColor: AppColors.lightPurple,
    primaryColorLight: AppColors.lightPurple,
    primaryColorDark: AppColors.primary,
    fontFamily: GoogleFonts.montserrat().fontFamily,
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    ),
    hintColor: AppColors.white.withOpacity(0.5),
  );
}
