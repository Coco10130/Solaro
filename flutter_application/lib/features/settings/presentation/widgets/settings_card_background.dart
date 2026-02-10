import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

class SettingsCardBackground extends StatelessWidget {
  final Widget child;

  const SettingsCardBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.card,
        border: Border.all(color: AppColors.borderLight.withValues(alpha: 0.5)),
      ),
      child: child,
    );
  }
}
