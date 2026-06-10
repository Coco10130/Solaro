import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/loading/custom_shimmer.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/error_component.dart';
import '../bloc/transit/transit_state.dart';
import 'transit_banner_card.dart';
import 'transit_banner_card_sheet.dart';

class NotificationBanner extends StatelessWidget {
  final TransitState state;

  const NotificationBanner({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        switch (state.status) {
          TransitStateStatus.loading => _buildLoading(context),
          TransitStateStatus.error => ErrorComponent(
            heading: "No transit insights for today",
            subheading: "Please check back tomorrow for new insights",
          ),
          TransitStateStatus.success => _buildSuccess(context),
          _ => SizedBox.shrink(),
        },
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 16,
          children: List.generate(
            3,
            (index) => Container(
              width: MediaQuery.of(context).size.width * 0.8,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomShimmer(width: 80, height: 16, radius: 24),
                      const SizedBox(width: 8),
                      CustomShimmer(width: 60, height: 16, radius: 24),
                      const Spacer(),
                      CustomShimmer(width: 40, height: 16, radius: 24),
                    ],
                  ),
                  const SizedBox(height: 16),
                  CustomShimmer(width: double.infinity, height: 20, radius: 24),
                  const SizedBox(height: 8),
                  CustomShimmer(width: 120, height: 16, radius: 24),
                  const SizedBox(height: 12),
                  CustomShimmer(width: double.infinity, height: 16, radius: 24),
                  const SizedBox(height: 6),
                  CustomShimmer(width: double.infinity, height: 16, radius: 24),
                  const SizedBox(height: 12),
                  CustomShimmer(width: 80, height: 16, radius: 24),
                ],
              ),
            ),
          ).toList(),
        ),
      ),
    );
  }

  Widget _buildSuccess(BuildContext context) {
    final transits = state.transitEntity;

    if (transits == null || transits.isEmpty) {
      return const SizedBox.shrink();
    }
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 16,
          children: transits
              .take(3)
              .map(
                (item) => GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      useRootNavigator: true,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      barrierColor: Colors.black.withValues(alpha: 0.6),
                      builder: (context) => BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                        child: TransitBannerCardSheet(transit: item),
                      ),
                    );
                  },
                  child: TransitBannerCard(transit: item),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Text('Transit Insights', style: AppTextStyles.headingMedium(context)),
          const Spacer(),
          GestureDetector(
            onTap: () {
              context.push('/transit', extra: state.transitEntity);
            },
            child: Text(
              'See all',
              style: AppTextStyles.captionRegular(context),
            ),
          ),
        ],
      ),
    );
  }
}
