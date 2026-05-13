import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/section_title.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shimmer/shimmer.dart';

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
        SectionTitle(
          title: "growth opportunity",
          icon: PhosphorIcons.chartLine(PhosphorIconsStyle.fill),
          color: Colors.green,
        ),
        const SizedBox(height: 16),
        _buildGrowthOpportunityCard(context),
      ],
    );
  }

  Widget _buildGrowthOpportunityCard(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return Container(
      width: double.infinity,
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
      child: _buildCardBody(context, isLight),
    );
  }

  Widget _buildCardBody(BuildContext context, bool isLight) {
    switch (state.status) {
      case GrowthOpportunityStateStatus.error:
        return _buildErrorCardBody(context);
      case GrowthOpportunityStateStatus.loading:
        return _buildLoadingCardBody(context);
      case GrowthOpportunityStateStatus.success:
        return _buildSuccessCardBody(context, isLight);
      default:
        return SizedBox.shrink();
    }
  }

  Widget _buildErrorCardBody(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.plant(PhosphorIconsStyle.duotone),
            size: 48,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            "Unable to load theme",
            style: AppTextStyles.bodyMedium(context),
          ),
          const SizedBox(height: 4),
          Text(
            "Try again later",
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingCardBody(BuildContext context) {
    final baseColor = Theme.of(context).colorScheme.surface;
    final highlightColor = Theme.of(context).cardColor;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Shimmer.fromColors(
          baseColor: baseColor,
          highlightColor: highlightColor,
          child: Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Shimmer.fromColors(
                baseColor: baseColor,
                highlightColor: highlightColor,
                child: Container(
                  height: 16,
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Shimmer.fromColors(
                baseColor: baseColor,
                highlightColor: highlightColor,
                child: Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Shimmer.fromColors(
                baseColor: baseColor,
                highlightColor: highlightColor,
                child: Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Shimmer.fromColors(
                baseColor: baseColor,
                highlightColor: highlightColor,
                child: Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessCardBody(BuildContext context, bool isLight) {
    return Row(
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
                  style: AppTextStyles.bodyRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
