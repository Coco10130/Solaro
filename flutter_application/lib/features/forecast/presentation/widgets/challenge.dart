import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/challenge/challenge_state.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

class Challenge extends StatelessWidget {
  final ChallengeState state;

  const Challenge({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildChallengeCard(context),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FadeInLeft(
        delay: const Duration(milliseconds: 100),
        child: Row(
          children: [
            Icon(
              PhosphorIcons.shieldWarning(PhosphorIconsStyle.fill),
              color: Colors.yellow,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'challenge'.toUpperCase(),
              style: AppTextStyles.bodyBold.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FadeInLeft(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  state.challengeEntity?.title ?? 'Loading ...',
                  style: AppTextStyles.subHeadingSemiBold,
                ),
              ),
              const Spacer(),
              FadeInRight(
                delay: const Duration(milliseconds: 200),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: _getSeverityColor(
                      state.challengeEntity?.severity ?? '',
                    ).shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    state.challengeEntity?.severity.capitalize() ??
                        'Loading ...',
                    style: AppTextStyles.captionBold.copyWith(
                      color: _getSeverityColor(
                        state.challengeEntity?.severity ?? '',
                      ).shade800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: Text(
              state.challengeEntity?.description.capitalize() ?? "Loading ...",
              style: AppTextStyles.bodyRegular.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildProgressBar(context),
        ],
      ),
    );
  }

  Widget _buildProgressBar(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            FadeInLeft(
              delay: const Duration(milliseconds: 400),
              child: Text("Focus Level", style: AppTextStyles.captionMedium),
            ),
            const Spacer(),
            FadeInRight(
              delay: const Duration(milliseconds: 400),
              child: Text(
                "${state.challengeEntity?.focusLevel.toString()}%",
                style: AppTextStyles.captionRegular,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          height: 6,
          decoration: BoxDecoration(
            color: AppColors.secondaryBackground,
            borderRadius: BorderRadius.circular(500),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: (state.challengeEntity?.focusLevel ?? 0.0) / 100,
            child: Container(
              height: double.infinity,
              decoration: BoxDecoration(
                color: _getSeverityColor(state.challengeEntity?.severity ?? ''),
                borderRadius: BorderRadius.circular(500),
              ),
            ),
          ),
        ),
      ],
    );
  }

  MaterialColor _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'info':
        return Colors.blue;
      case 'caution':
        return Colors.orange;
      case 'warning':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
