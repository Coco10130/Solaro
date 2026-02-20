import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/color_util.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_horoscope/daily_horoscope_state.dart';
import 'package:flutter_application/features/home/presentation/widgets/soft_gradient_card.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class TodaysFocus extends StatelessWidget {
  final DailyHoroscopeState state;

  const TodaysFocus({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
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
          state.dailyHoroscopeResponseEntity?.todaysFocus.horoscope ??
              "Loading ..",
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
