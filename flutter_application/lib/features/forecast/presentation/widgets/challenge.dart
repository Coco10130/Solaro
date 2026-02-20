import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/challenge/challenge_state.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class Challenge extends StatelessWidget {
  final ChallengeState state;

  const Challenge({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final severityColor = _getSeverityColor(
      state.challengeEntity?.severity ?? '',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        _buildChallengeCard(context, severityColor),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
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
              style: AppTextStyles.bodyBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengeCard(
    BuildContext context,
    MaterialColor severityColor,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        color: Theme.of(context).scaffoldBackgroundColor,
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
                  style: AppTextStyles.subHeadingSemiBold(context),
                ),
              ),
              const Spacer(),
              FadeInRight(
                delay: const Duration(milliseconds: 200),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Theme.of(context).colorScheme.surface
                        : severityColor.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    state.challengeEntity?.severity.capitalize() ??
                        'Loading ...',
                    style: AppTextStyles.captionBold(
                      context,
                    ).copyWith(color: severityColor.shade800),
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
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ),
          const SizedBox(height: 16),
          _buildProgressBar(context, severityColor),
        ],
      ),
    );
  }

  Widget _buildProgressBar(BuildContext context, MaterialColor severityColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            FadeInLeft(
              delay: const Duration(milliseconds: 400),
              child: Text(
                "Focus Level",
                style: AppTextStyles.captionMedium(context),
              ),
            ),
            const Spacer(),
            FadeInRight(
              delay: const Duration(milliseconds: 400),
              child: Text(
                "${state.challengeEntity?.focusLevel.toString()}%",
                style: AppTextStyles.captionRegular(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          height: 6,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(500),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: (state.challengeEntity?.focusLevel ?? 0.0) / 100,
            child: Container(
              height: double.infinity,
              decoration: BoxDecoration(
                color: severityColor,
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
