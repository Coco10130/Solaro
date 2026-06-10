import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../../../../core/utils/text_util.dart';
import '../../domain/entity/house_placement_entity.dart';
import '../bloc/house_placement/house_placement_state.dart';

class HousePlacement extends StatelessWidget {
  final HousePlacementState state;

  const HousePlacement({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        switch (state.status) {
          HousePlacementStateStatus.loading => _buildLoading(context),
          HousePlacementStateStatus.error => _buildError(context),
          HousePlacementStateStatus.success => _buildSuccess(context),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  Widget _buildSuccess(BuildContext context) {
    return _buildHousePlacementList(context);
  }

  Widget _buildError(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 40,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(
            'Failed to load house placements',
            style: AppTextStyles.subHeadingSemiBold(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Please try again later.',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Column(
      children: List.generate(
        3,
        (i) => Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          margin: EdgeInsets.only(bottom: i != 2 ? 16 : 0),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              CustomShimmer(width: 32, height: 32, radius: 500),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomShimmer(width: 64, height: 18, radius: 24),
                    const SizedBox(height: 8),
                    CustomShimmer(width: 120, height: 14, radius: 24),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              CustomShimmer(width: 48, height: 24, radius: 6),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FadeInLeft(
        delay: const Duration(milliseconds: 100),
        child: Text(
          "House Placements",
          style: AppTextStyles.headingMedium(context),
        ),
      ),
    );
  }

  Widget _buildHousePlacementList(BuildContext context) {
    final list = state.housePlacement ?? [];
    final itemCount = list.length > 3 ? 3 : list.length;

    return Column(
      children: List.generate(
        itemCount,
        (index) => Column(
          children: [
            _buildHousePlacementCard(context, list[index], index),
            if (index != itemCount - 1) const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildHousePlacementCard(
    BuildContext context,
    HousePlacementEntity placement,
    int index,
  ) {
    return FadeInLeft(
      delay: Duration(milliseconds: 100 * index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                placement.roman,
                style: AppTextStyles.captionBold(context).copyWith(
                  color: Theme.of(context).colorScheme.onTertiary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(child: _buildCardContent(context, placement)),
            const SizedBox(width: 16),
            _buildStatus(context, placement.theme),
            // const SizedBox(width: 16),
            // Icon(
            //   PhosphorIconsRegular.caretRight,
            //   color: Theme.of(context).colorScheme.onTertiary,
            //   size: 14,
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardContent(
    BuildContext context,
    HousePlacementEntity placement,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(placement.name, style: AppTextStyles.subHeadingBold(context)),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              placement.sign,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
            const SizedBox(width: 8),
            Text(
              "•",
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            ),
            const SizedBox(width: 8),
            Text(
              placement.planets.isNotEmpty
                  ? placement.planets.map((p) => p.capitalize()).join(", ")
                  : "Empty House",
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatus(BuildContext context, String theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Center(
        child: Text(
          theme.toUpperCase(),
          style: AppTextStyles.captionBold(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
        ),
      ),
    );
  }
}
