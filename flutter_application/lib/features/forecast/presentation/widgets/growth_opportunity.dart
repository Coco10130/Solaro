import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../bloc/growth_opportunity/growth_opportunity_state.dart';

class GrowthOpportunity extends StatelessWidget {
  final GrowthOpportunityState state;

  const GrowthOpportunity({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        _buildGrowthOpportunityCard(context),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FadeInLeft(
        delay: const Duration(milliseconds: 100),
        child: Row(
          children: [
            Icon(
              PhosphorIcons.chartLine(PhosphorIconsStyle.fill),
              color: Colors.green,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'growth opportunity'.toUpperCase(),
              style: AppTextStyles.bodyBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrowthOpportunityCard(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: isLight
              ? Colors.green.shade50
              : Colors.green.shade900.withValues(alpha: 0.4),
        ),
        color: Colors.green.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isLight
                  ? Colors.green.shade100
                  : Colors.green.shade800.withValues(alpha: 0.2),
            ),
            child: Image(
              image: Assets.images.leaves.provider(),
              height: 24,
              width: 24,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElasticIn(
                  delay: const Duration(milliseconds: 200),
                  child: Text(
                    state.growthOpportunity?.title ?? 'Loading ...',
                    style: AppTextStyles.subHeadingBold(context),
                  ),
                ),
                const SizedBox(height: 4),
                FadeInUp(
                  delay: const Duration(milliseconds: 300),
                  child: Text(
                    state.growthOpportunity?.message ?? 'Loading ...',
                    style: AppTextStyles.bodyRegular(context).copyWith(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
