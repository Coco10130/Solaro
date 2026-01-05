import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/custom_circle_indicator.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';

class ResultMatch extends StatelessWidget {
  final SummaryEntity summary;

  const ResultMatch({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final percent = (summary.totalScore / 100).clamp(0.0, 1.0);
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
                    percent: percent,
                    radius: 48,
                    lineWidth: 16,
                    fontSize: 12,
                    card: AppColors.surface,
                  ),
                ),
                const SizedBox(width: 16),
                _matchResultInfo(summary),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _matchResultInfo(SummaryEntity summary) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            summary.zodiacPairing,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            summary.tagline,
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
              summary.matchLabel,
              style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
