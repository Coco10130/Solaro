import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';

enum KeyInsightsCardType { love, communication, chemistry, longTermPotential }

class KeyInsightsCard extends StatelessWidget {
  const KeyInsightsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardBackground(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(500),
                    gradient: gradient(KeyInsightsCardType.chemistry),
                  ),
                  child: Icon(
                    Icons.favorite_rounded,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  "Love & Emotional",
                  style: AppTextStyles.bodyLargeSemiBold,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ProgressBar(
                    progress: 0.87,
                    gradient: gradient(KeyInsightsCardType.chemistry),
                  ),
                ),
                const SizedBox(width: 16),
                Text('32%', style: AppTextStyles.bodyMedium),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Deep emotional resonance and mutual understanding create a strong foundation for intimacy.',
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  LinearGradient gradient(KeyInsightsCardType type) {
    switch (type) {
      case KeyInsightsCardType.love:
        return AppColors.loveGradient;
      case KeyInsightsCardType.communication:
        return AppColors.socialGradient;
      case KeyInsightsCardType.chemistry:
        return AppColors.selfGradient;
      case KeyInsightsCardType.longTermPotential:
        return AppColors.workGradient;
    }
  }
}
