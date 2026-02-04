import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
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
          color: const Color(0xFFF1E3DA),
          waveHeight: 18.0,
          frequency: 2.0,
          phase: 0.0,
        ),
        WaveConfig(
          bottomPosition: 0,
          height: 180,
          color: const Color(0xFFF3E8E0),
          waveHeight: 16.0,
          frequency: 1.5,
          phase: 0.5,
        ),
        WaveConfig(
          bottomPosition: 0,
          height: 160,
          color: const Color(0xFFF5ECE6),
          waveHeight: 12.0,
          frequency: 1.8,
          phase: 1.0,
        ),
      ],
      child: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        const SizedBox(height: 24),
        Text(
          state.dailyHoroscopeResponseEntity?.todaysFocus.horoscope ??
              "Loading ..",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodyRegular,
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
                  child: _buildTags(tag),
                );
              })
              .toList(),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("TODAY'S FOCUS", style: AppTextStyles.captionBold),
              const SizedBox(height: 8),
              Text(
                state.dailyHoroscopeResponseEntity?.todaysFocus.heading ??
                    "Loading ...",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.headingSemiBold,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.background,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              PhosphorIcons.info(PhosphorIconsStyle.regular),
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTags(String tag) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(500),
      ),
      child: Text(
        tag.capitalize(),
        style: AppTextStyles.bodyMedium.copyWith(
          color: StringColorUtil.getColor(tag),
        ),
      ),
    );
  }
}
