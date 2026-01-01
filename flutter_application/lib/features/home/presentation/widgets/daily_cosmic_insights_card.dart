import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/utils/text_utils.dart';
import 'package:flutter_application/features/home/domain/entity/daily_cosmic_insight_entity.dart';
import 'package:flutter_application/gen/assets.gen.dart';

class DailyCosmicInsightsCard extends StatelessWidget {
  final DailyCosmicInsightEntity? data;

  const DailyCosmicInsightsCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: CardBackground(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Positioned(
                top: -70,
                right: -70,
                child: Image(
                  image: Assets.images.dailyCosmicInsights.provider(),
                  fit: BoxFit.cover,
                ),
              ),
              _content(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.star_rounded, color: Color(0xFFFACA05)),
              const SizedBox(width: 6),
              Text(
                'Daily Cosmic Insight',
                style: AppTextStyles.bodyLargeMedium,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: MediaQuery.of(context).size.width / 1.7,
            child: Text(
              data?.message ?? "Error",
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                data?.tags.map((tag) => _dailyInsightsStatus(tag)).toList() ??
                [],
          ),
        ],
      ),
    );
  }

  Widget _dailyInsightsStatus(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        TextUtils.capitalizeFirst(text),
        style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
      ),
    );
  }
}
