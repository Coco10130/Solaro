import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/widget/custom_border_radius.dart';

class DailyInsights extends StatelessWidget {
  const DailyInsights({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBorderRadius(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Color(0xFFFACA05)),
                    const SizedBox(width: 6),
                    Text(
                      'Daily Cosmic Insight',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              "Mercury's alignment brings clarity to your communication. This is an excellent day for meaningful conversations and creative expression. Trust your intuition as Neptune enhances your emotional intelligence.",
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                dailyInsightsStatus('Communication'),
                const SizedBox(width: 8),
                dailyInsightsStatus('Intuition'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget dailyInsightsStatus(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
      ),
    );
  }
}
