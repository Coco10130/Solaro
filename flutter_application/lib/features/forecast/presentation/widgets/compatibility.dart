import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/compatibility_insights/compatibility_insights_state.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

class Compatibility extends StatelessWidget {
  final CompatibilityInsightsState state;

  const Compatibility({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(),
        const SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: FadeInLeft(
                  delay: const Duration(milliseconds: 200),
                  child: _buildCompatibilityCard(
                    "best match",
                    state
                            .compatibilityInsightsEntity
                            ?.bestMatch
                            .lifePathNumber ??
                        '',
                    state.compatibilityInsightsEntity?.bestMatch.description ??
                        '',
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FadeInRight(
                  delay: const Duration(milliseconds: 200),
                  child: _buildCompatibilityCard(
                    "avoid",
                    state.compatibilityInsightsEntity?.avoid.lifePathNumber ??
                        '',
                    state.compatibilityInsightsEntity?.avoid.description ?? '',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FadeInLeft(
        delay: const Duration(milliseconds: 100),
        child: Row(
          children: [
            Icon(
              PhosphorIcons.heart(PhosphorIconsStyle.fill),
              color: Colors.pink,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'compatibility'.toUpperCase(),
              style: AppTextStyles.bodyBold.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompatibilityCard(
    String heading,
    String description,
    String status,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            heading.toUpperCase(),
            style: AppTextStyles.bodyBold.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: AppTextStyles.headingSemiBold.copyWith(
              height: 0.9,
              fontSize: 32,
            ),
          ),
          const SizedBox(height: 12),
          Text(status, style: AppTextStyles.captionRegular),
        ],
      ),
    );
  }
}
