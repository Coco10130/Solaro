import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/custom_circle_indicator.dart';

class ResultMatch extends StatelessWidget {
  const ResultMatch({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: CardBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: IntrinsicHeight(
            child: Row(
              children: [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: CustomCircleProgressIndicator(
                    percent: 0.8,
                    radius: 48,
                    lineWidth: 16,
                    fontSize: 12,
                    card: AppColors.surface,
                  ),
                ),
                const SizedBox(width: 16),
                _matchResultInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _matchResultInfo() {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Scorpio x Pisces',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'A harmonious connection with deep emotional potential and natural understanding',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'Strong Match',
              style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
