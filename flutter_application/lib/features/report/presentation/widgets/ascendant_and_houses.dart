import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/loading/custom_shimmer.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../bloc/ascendant/ascendant_state.dart';
import 'ascendant_card.dart';
import 'house_card.dart';
import 'report_section_title.dart';

class AscendantAndHouses extends StatelessWidget {
  final AscendantState state;

  const AscendantAndHouses({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: ReportSectionTitle(title: 'Ascendant and Houses'),
        ),
        const SizedBox(height: 16),
        switch (state.status) {
          AscendantStateStatus.loading => _buildLoading(context),
          AscendantStateStatus.failure => _buildError(context),
          AscendantStateStatus.success => _buildSuccess(context),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    final base = Theme.of(context).colorScheme.surface;
    final highlight = Theme.of(context).cardColor;

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: highlight,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomShimmer(width: 80, height: 16, radius: 12),
              const SizedBox(height: 12),
              CustomShimmer(width: 200, height: 24, radius: 12),
              const SizedBox(height: 12),
              Row(
                children: [
                  CustomShimmer(width: 120, height: 16, radius: 12),
                  const Spacer(),
                  CustomShimmer(width: 120, height: 16, radius: 12),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        MasonryGridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          itemBuilder: (_, _) => _buildShimmerGrid(context, base, highlight),
        ),
      ],
    );
  }

  Widget _buildShimmerGrid(BuildContext context, Color base, Color highlight) {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: highlight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomShimmer(width: 60, height: 16, radius: 12),
              const Spacer(),
              CustomShimmer(width: 24, height: 16, radius: 12),
            ],
          ),
          const SizedBox(height: 16),
          CustomShimmer(width: 120, height: 16, radius: 12),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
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
            'Failed to load ascendant & houses',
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
    final ascendant = state.ascendantResponseEntity?.ascendant;
    final houses = state.ascendantResponseEntity?.houses ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AscendantCard(
          label: ascendant?.label ?? '',
          sign: ascendant?.sign ?? '',
          dms: ascendant?.ascendantDegree ?? '',
        ),
        const SizedBox(height: 16),
        MasonryGridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          itemBuilder: (_, i) => HouseCard(
            roman: houses[i].roman,
            dms: houses[i].ascendantDegree,
            sign: houses[i].sign,
          ),
        ),
        const SizedBox(height: 16),
        _buildViewAllHousesButton(context),
      ],
    );
  }

  Widget _buildViewAllHousesButton(BuildContext context) {
    return InkWell(
      onTap: () =>
          context.push('/all-house', extra: state.ascendantResponseEntity),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Center(
          child: Text(
            'View All 12 Houses',
            style: AppTextStyles.bodySemiBold(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
        ),
      ),
    );
  }
}
