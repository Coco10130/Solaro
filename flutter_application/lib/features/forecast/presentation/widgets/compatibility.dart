import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../bloc/compatibility_insights/compatibility_insights_state.dart';

class Compatibility extends StatelessWidget {
  final CompatibilityInsightsState state;

  const Compatibility({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final insights = state.compatibilityInsightsEntity;

    final hasData =
        insights != null &&
        insights.totalMatches > 0 &&
        (insights.bestMatch != null || insights.avoid != null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        if (hasData)
          IntrinsicHeight(
            child: Row(
              children: [
                // Best Match Card
                Expanded(
                  child: FadeInLeft(
                    delay: const Duration(milliseconds: 200),
                    child: insights.bestMatch != null
                        ? _buildCompatibilityCard(
                            context,
                            "best match",
                            insights.bestMatch!.lifePathNumber,
                            insights.bestMatch!.description,
                            isPositive: true,
                          )
                        : _buildEmptyCard(context, "best match"),
                  ),
                ),
                const SizedBox(width: 16),
                // Avoid Card
                Expanded(
                  child: FadeInRight(
                    delay: const Duration(milliseconds: 200),
                    child: insights.avoid != null
                        ? _buildCompatibilityCard(
                            context,
                            "avoid",
                            insights.avoid!.lifePathNumber,
                            insights.avoid!.description,
                            isPositive: false,
                          )
                        : _buildEmptyCard(context, "avoid"),
                  ),
                ),
              ],
            ),
          )
        else
          _buildNoDataState(context),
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
              PhosphorIcons.heart(PhosphorIconsStyle.fill),
              color: Colors.pink,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'compatibility'.toUpperCase(),
              style: AppTextStyles.bodyBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompatibilityCard(
    BuildContext context,
    String heading,
    String lifePathNumber,
    String description, {
    bool isPositive = true,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            heading.toUpperCase(),
            style: AppTextStyles.bodyBold(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
          const SizedBox(height: 12),
          Text(
            lifePathNumber,
            style: AppTextStyles.headingSemiBold(context).copyWith(
              height: 0.9,
              fontSize: 32,
              color: isPositive ? Colors.green : Colors.red.shade300,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: AppTextStyles.captionRegular(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCard(BuildContext context, String type) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            type.toUpperCase(),
            style: AppTextStyles.bodyBold(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
          const SizedBox(height: 12),
          Icon(
            PhosphorIcons.minusCircle(PhosphorIconsStyle.regular),
            size: 32,
            color: Theme.of(context).colorScheme.onSecondary.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 8),
          Text(
            'No data',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary.withValues(alpha: 0.3)),
          ),
        ],
      ),
    );
  }

  Widget _buildNoDataState(BuildContext context) {
    return FadeIn(
      delay: const Duration(milliseconds: 200),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).dividerColor),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(
              PhosphorIcons.heartBreak(PhosphorIconsStyle.regular),
              size: 48,
              color: Theme.of(context).colorScheme.onSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No Compatibility Insights Yet',
              style: AppTextStyles.bodyBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              'Connect with others to discover your compatibility matches',
              style: AppTextStyles.captionRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary.withValues(alpha: 0.5)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
