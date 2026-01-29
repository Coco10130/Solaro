import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/home/presentation/widgets/soft_gradient_card.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class TodaysFocus extends StatelessWidget {
  const TodaysFocus({super.key});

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
          "Keep it simple. Say the thing you've been avoiding.",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodyRegular,
        ),
        const SizedBox(height: 24),
        _buildStatus(),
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
                "Clarity brings momentum.",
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

  Widget _buildStatus() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(500),
          ),
          child: Text('Calm', style: AppTextStyles.bodyMedium),
        ),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(500),
          ),
          child: Text('Calm', style: AppTextStyles.bodyMedium),
        ),
      ],
    );
  }
}
