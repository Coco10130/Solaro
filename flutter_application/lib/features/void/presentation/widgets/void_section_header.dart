import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

class VoidSectionHeader extends StatelessWidget {
  final int color1;
  final int color2;
  final IconData icon;
  final String heading;
  final String subHeading;

  const VoidSectionHeader({
    super.key,
    required this.color1,
    required this.color2,
    required this.icon,
    required this.heading,
    required this.subHeading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [Color(color1), Color(color2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Icon(icon, color: AppColors.textPrimary),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              heading,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Text(subHeading, style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }
}
