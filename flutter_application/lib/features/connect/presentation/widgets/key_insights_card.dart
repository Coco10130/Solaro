import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';

enum KeyInsightsCardType { love, communication, chemistry, longTermPotential }

class KeyInsightsCard extends StatelessWidget {
  final ScoresEntity scores;
  final ScoreDetailEntity score;
  final KeyInsightsCardType type;

  const KeyInsightsCard({
    super.key,
    required this.scores,
    required this.score,
    required this.type,
  });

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
                    gradient: gradient(type),
                  ),
                  child: Icon(
                    Icons.favorite_rounded,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  scoreTitle(score, scores),
                  style: AppTextStyles.bodyLargeSemiBold,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ProgressBar(
                    progress: score.value / 100,
                    gradient: gradient(type),
                  ),
                ),
                const SizedBox(width: 16),
                Text('${score.value}%', style: AppTextStyles.bodyMedium),
              ],
            ),
            const SizedBox(height: 16),
            Divider(
              height: 1,
              color: AppColors.surface,
              radius: BorderRadius.circular(2),
            ),
            const SizedBox(height: 16),
            Text(score.description, style: AppTextStyles.bodyMedium),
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

  String scoreTitle(ScoreDetailEntity score, ScoresEntity scores) {
    if (score == scores.loveEmotional) return "Love & Emotional";
    if (score == scores.communication) return "Communication";
    if (score == scores.chemistry) return "Chemistry";
    if (score == scores.longTerm) return "Long - Term Potential";
    return "Unknown";
  }
}
