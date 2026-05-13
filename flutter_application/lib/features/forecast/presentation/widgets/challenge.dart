import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../../../../core/utils/text_util.dart';
import '../bloc/challenge/challenge_state.dart';
import 'section_title.dart';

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
        SectionTitle(
          title: "challenge",
          icon: PhosphorIcons.shieldWarning(PhosphorIconsStyle.fill),
          color: Colors.yellow,
        ),
        const SizedBox(height: 16),
        _buildChallengeCard(context, severityColor),
      ],
    );
  }

  Widget _buildChallengeCard(
    BuildContext context,
    MaterialColor severityColor,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: _buildChallengeCardBody(context, severityColor, isDark),
    );
  }

  Widget _buildChallengeCardBody(
    BuildContext context,
    MaterialColor severityColor,
    bool isDark,
  ) {
    return switch (state.status) {
      ChallengeStateStatus.loading => _buildLoadingChallengeCardBody(context),
      ChallengeStateStatus.error => _buildErrorChallengeCardBody(context),
      ChallengeStateStatus.success => _buildSuccessChallengeCardBody(
        context,
        severityColor,
        isDark,
      ),
      _ => SizedBox.shrink(),
    };
  }

  Widget _buildErrorChallengeCardBody(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          PhosphorIcons.mountains(PhosphorIconsStyle.duotone),
          size: 48,
          color: Theme.of(context).colorScheme.onSecondary,
        ),
        const SizedBox(height: 16),
        Text(
          "Today's challenge is still unfolding",
          style: AppTextStyles.bodyMedium(context),
        ),
        const SizedBox(height: 4),
        Text(
          "Please check again shortly",
          style: AppTextStyles.captionRegular(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
        ),
      ],
    );
  }

  Widget _buildLoadingChallengeCardBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomShimmer(width: 80, height: 16, radius: 24),
            const Spacer(),
            CustomShimmer(width: 56, height: 16, radius: 24),
          ],
        ),
        const SizedBox(height: 16),
        CustomShimmer(width: double.infinity, height: 16, radius: 24),
        const SizedBox(height: 4),
        CustomShimmer(width: double.infinity, height: 16, radius: 24),
        const SizedBox(height: 24),
        CustomShimmer(width: double.infinity, height: 16, radius: 24),
      ],
    );
  }

  Widget _buildSuccessChallengeCardBody(
    BuildContext context,
    MaterialColor severityColor,
    bool isDark,
  ) {
    return Column(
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
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark
                      ? Theme.of(context).colorScheme.surface
                      : severityColor.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  state.challengeEntity?.severity.capitalize() ?? 'Loading ...',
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
