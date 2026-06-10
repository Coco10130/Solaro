import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.background,
    cardColor: AppColors.card,
    dividerColor: AppColors.borderLight,
    disabledColor: AppColors.textMuted,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.textPrimary,
      onSecondary: AppColors.textSecondary,
      tertiary: AppColors.success,
      onTertiary: AppColors.textTertiary,
      surface: AppColors.secondaryBackground,
      error: AppColors.error,
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.darkBackground,
    cardColor: AppColors.darkCard,
    dividerColor: AppColors.darkBorderLight,
    disabledColor: AppColors.darkTextMuted,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkTextPrimary,
      onSecondary: AppColors.darkTextSecondary,
      tertiary: AppColors.darkSuccess,
      onTertiary: AppColors.darkTextTertiary,
      surface: AppColors.darkSurface,
      error: AppColors.darkError,
    ),
  );
}
