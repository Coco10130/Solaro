import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../../../../core/utils/color_util.dart';
import '../../../../core/utils/text_util.dart';
import '../bloc/daily_horoscope/daily_horoscope_state.dart';
import 'soft_gradient_card.dart';

class TodaysFocus extends StatelessWidget {
  final DailyHoroscopeState state;

  const TodaysFocus({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return switch (state.status) {
      DailyHoroscopeStateStatus.loading => _buildLoadingBody(context),
      DailyHoroscopeStateStatus.error => _buildErrorBody(context),
      DailyHoroscopeStateStatus.success => _buildSuccessBody(context),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildErrorBody(BuildContext context) {
    return SizedBox(
      height: 224,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.cloudWarning(PhosphorIconsStyle.duotone),
            size: 48,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            "Unable to load today’s focus",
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

  Widget _buildLoadingBody(BuildContext context) {
    return Container(
      height: 224,
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomShimmer(width: 80, height: 16, radius: 24),
          const SizedBox(height: 24),
          CustomShimmer(width: 200, height: 24, radius: 24),
          const SizedBox(height: 24),
          CustomShimmer(width: double.infinity, height: 16, radius: 24),
          const SizedBox(height: 8),
          CustomShimmer(width: double.infinity, height: 16, radius: 24),
          const Spacer(),
          Row(
            children: [
              CustomShimmer(width: 80, height: 24, radius: 24),
              const SizedBox(width: 12),
              CustomShimmer(width: 80, height: 24, radius: 24),
              const SizedBox(width: 12),
              CustomShimmer(width: 80, height: 24, radius: 24),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessBody(BuildContext context) {
    return SoftGradientCard(
      customWaves: [
        WaveConfig(
          bottomPosition: 0,
          height: 200,
          color: Theme.of(context).brightness == Brightness.light
              ? Color(0xFFF3E8E0)
              : Color(0xFF957EFF),
          waveHeight: 18.0,
          frequency: 2.0,
          phase: 0.0,
        ),
        WaveConfig(
          bottomPosition: 0,
          height: 180,
          color: Theme.of(context).brightness == Brightness.light
              ? Color(0xFFF3E8E0)
              : Color(0xFFA991FF),
          waveHeight: 16.0,
          frequency: 1.5,
          phase: 0.5,
        ),
        WaveConfig(
          bottomPosition: 0,
          height: 160,
          color: Theme.of(context).brightness == Brightness.light
              ? Color(0xFFF5ECE6)
              : Color(0xFFB5A8FF),
          waveHeight: 12.0,
          frequency: 1.8,
          phase: 1.0,
        ),
      ],
      child: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context, isDark),
        const SizedBox(height: 24),
        Text(
          state.dailyHoroscopeResponseEntity?.todaysFocus.horoscope ?? "N/A",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodyRegular(context),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: (state.dailyHoroscopeResponseEntity?.todaysFocus.tags ?? [])
              .asMap()
              .entries
              .map((entry) {
                final index = entry.key;
                final tag = entry.value;
                return FadeInUp(
                  delay: Duration(milliseconds: 200 * index),
                  child: _buildTags(context, tag, isDark),
                );
              })
              .toList(),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("TODAY'S FOCUS", style: AppTextStyles.captionBold(context)),
              const SizedBox(height: 8),
              Text(
                state.dailyHoroscopeResponseEntity?.todaysFocus.heading ??
                    "Loading ...",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.headingSemiBold(context),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white38
                : Theme.of(context).scaffoldBackgroundColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              PhosphorIcons.info(PhosphorIconsStyle.regular),
              color: isDark
                  ? Colors.white
                  : Theme.of(context).colorScheme.onSecondary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTags(BuildContext context, String tag, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.white38 : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(500),
      ),
      child: Text(
        tag.capitalize(),
        style: AppTextStyles.bodyMedium(
          context,
        ).copyWith(color: StringColorUtil.getColor(tag)),
      ),
    );
  }
}
