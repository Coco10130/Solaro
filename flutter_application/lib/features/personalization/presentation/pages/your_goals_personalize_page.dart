import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class YourGoalsPersonalizePage extends StatelessWidget {
  const YourGoalsPersonalizePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body(context));
  }

  Widget body(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.textMuted),
          ),
          child: Center(
            child: Text(
              'Animation',
              style: TextStyle(color: AppColors.textMuted, fontSize: 24),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          "Let's personalize your experience",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        SizedBox(height: 12),
        Text(
          "You'll receive personalized insights, tips, and daily guidance drawn from your unique birth chart - a snapshot of the sky at the exact time and place you were born.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
