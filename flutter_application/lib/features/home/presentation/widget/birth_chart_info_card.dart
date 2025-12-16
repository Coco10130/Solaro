import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class BirthChartInfoCard extends StatelessWidget {
  final String title;
  final String info;
  const BirthChartInfoCard({
    super.key,
    required this.title,
    required this.info,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        Text(
          info,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
