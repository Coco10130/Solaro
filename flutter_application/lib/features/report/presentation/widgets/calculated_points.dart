import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../bloc/aspects_points/aspects_points_state.dart';
import 'report_section_title.dart';

class CalculatedPoints extends StatelessWidget {
  final AspectsPointsState state;

  const CalculatedPoints({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: ReportSectionTitle(title: 'Calculated Points'),
        ),
        const SizedBox(height: 16),
        switch (state.status) {
          AspectsPointsStateStatus.loading => _buildLoading(context),
          AspectsPointsStateStatus.error => _buildError(context),
          AspectsPointsStateStatus.success => _buildSuccess(context),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Row(
      children: [
        _buildShimmerCard(context),
        const SizedBox(width: 16),
        _buildShimmerCard(context),
      ],
    );
  }

  Widget _buildShimmerCard(BuildContext context) {
    final highlight = Theme.of(context).cardColor;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: highlight,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            CustomShimmer(width: 36, height: 36, radius: 500),
            const SizedBox(height: 16),
            CustomShimmer(width: 80, height: 14, radius: 24),
            const SizedBox(height: 8),
            CustomShimmer(width: 60, height: 14, radius: 24),
          ],
        ),
      ),
    );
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
            'Failed to load calculated points',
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

  Widget _buildSuccess(BuildContext context) {
    final points = state.aspectsPointsResponseEntity?.calculatedPoints ?? [];
    if (points.length < 2) return const SizedBox.shrink();

    return IntrinsicHeight(
      child: Row(
        children: [
          _buildCard(
            context,
            PhosphorIcons.aperture(PhosphorIconsStyle.fill),
            points[0].label,
            points[0].sign,
          ),
          const SizedBox(width: 16),
          _buildCard(
            context,
            PhosphorIcons.magnet(PhosphorIconsStyle.fill),
            points[1].label,
            points[1].sign,
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    IconData icon,
    String heading,
    String data,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon),
            ),
            const SizedBox(height: 16),
            Text(
              heading.toUpperCase(),
              style: AppTextStyles.bodySemiBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            ),
            const SizedBox(height: 4),
            Text(
              data,
              style: AppTextStyles.subHeadingBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
