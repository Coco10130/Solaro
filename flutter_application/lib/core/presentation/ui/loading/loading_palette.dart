import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

class LoadingPalette {
  final Color background;
  final Color ring1; // inner  — primary tint
  final Color ring2; // middle — border
  final Color ring3; // outer  — surface edge
  final Color planet1; // primary
  final Color planet2; // border
  final Color planet3; // surface + border ring
  final Color planet3Border;
  final Color textMain;
  final Color textSub;
  final Color dot;
  final List<Color> starColors;

  const LoadingPalette({
    required this.background,
    required this.ring1,
    required this.ring2,
    required this.ring3,
    required this.planet1,
    required this.planet2,
    required this.planet3,
    required this.planet3Border,
    required this.textMain,
    required this.textSub,
    required this.dot,
    required this.starColors,
  });

  factory LoadingPalette.dark() => const LoadingPalette(
    background: AppColors.darkBackground,
    ring1: AppColors.darkPrimary,
    ring2: AppColors.darkBorder,
    ring3: AppColors.darkSurface,
    planet1: AppColors.darkPrimary,
    planet2: AppColors.darkBorder,
    planet3: AppColors.darkSurface,
    planet3Border: AppColors.darkBorder,
    textMain: AppColors.darkTextPrimary,
    textSub: AppColors.darkTextSecondary,
    dot: AppColors.darkPrimary,
    starColors: [
      AppColors.darkPrimary,
      AppColors.darkTextPrimary,
      AppColors.darkTextSecondary,
      AppColors.darkBorder,
    ],
  );

  factory LoadingPalette.light() => const LoadingPalette(
    background: AppColors.background,
    ring1: AppColors.primary,
    ring2: AppColors.border,
    ring3: AppColors.borderLight,
    planet1: AppColors.primary,
    planet2: AppColors.border,
    planet3: AppColors.borderLight,
    planet3Border: AppColors.border,
    textMain: AppColors.textPrimary,
    textSub: AppColors.textSecondary,
    dot: AppColors.primary,
    starColors: [
      AppColors.primary,
      AppColors.textMuted,
      AppColors.border,
      AppColors.borderLight,
    ],
  );

  static LoadingPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? LoadingPalette.dark()
      : LoadingPalette.light();
}
