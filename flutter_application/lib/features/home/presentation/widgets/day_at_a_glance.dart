import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../bloc/daily_horoscope/daily_horoscope_state.dart';
import 'day_at_a_glance_card.dart';

class DayAtAGlance extends StatelessWidget {
  final DailyHoroscopeState state;

  const DayAtAGlance({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        _buildContent(context),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    return switch (state.status) {
      DailyHoroscopeStateStatus.loading => _buildLoadingBody(context),
      DailyHoroscopeStateStatus.error => _buildErrorBody(context),
      DailyHoroscopeStateStatus.success => _buildDayAtAGlanceCards(context),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildLoadingBody(BuildContext context) {
    return Column(
      children: [
        _buildLoadingCard(context),
        const SizedBox(height: 12),
        _buildLoadingCard(context),
        const SizedBox(height: 12),
        _buildLoadingCard(context),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildLoadingCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).cardColor,
      ),
      child: Row(
        children: [
          CustomShimmer(width: 46, height: 46, radius: 500),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomShimmer(width: 48, height: 14, radius: 24),
                const SizedBox(height: 8),
                CustomShimmer(width: double.infinity, height: 14, radius: 24),
              ],
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return SizedBox(
      height: 270,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.cloudSlash(PhosphorIconsStyle.duotone),
            size: 48,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            "Unable to load today's insights",
            style: AppTextStyles.bodyMedium(context),
          ),
          const SizedBox(height: 4),
          Text(
            "Please try again in a moment",
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        'Day at a glance',
        style: AppTextStyles.headingMedium(context),
      ),
    );
  }

  Widget _buildDayAtAGlanceCards(BuildContext context) {
    final dayAtGlance = state.dailyHoroscopeResponseEntity!.dayAtAGlance;

    return Column(
      children: [
        FadeInLeft(
          delay: const Duration(milliseconds: 100),
          child: DayAtAGlanceCard(
            heading: 'Love',
            category: dayAtGlance.love.heading,
            description: dayAtGlance.love.description,
          ),
        ),
        const SizedBox(height: 12),
        FadeInLeft(
          delay: const Duration(milliseconds: 250),
          child: DayAtAGlanceCard(
            heading: 'Work',
            category: dayAtGlance.work.heading,
            description: dayAtGlance.work.description,
          ),
        ),
        const SizedBox(height: 12),
        FadeInLeft(
          delay: const Duration(milliseconds: 400),
          child: DayAtAGlanceCard(
            heading: 'Self',
            category: dayAtGlance.self.heading,
            description: dayAtGlance.self.description,
          ),
        ),
      ],
    );
  }
}
