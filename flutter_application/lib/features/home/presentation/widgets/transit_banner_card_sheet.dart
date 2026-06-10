import 'package:flutter/material.dart';
import 'package:flutter_application/core/utils/text_util.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/color_util.dart';
import '../../domain/entity/transit_entity.dart';

class TransitBannerCardSheet extends StatelessWidget {
  final TransitEntity transit;

  const TransitBannerCardSheet({super.key, required this.transit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.6,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopRow(context),
            const SizedBox(height: 16),
            Text(
              transit.title,
              style: AppTextStyles.subHeadingSemiBold(context),
            ),
            const SizedBox(height: 2),
            Text(
              transit.theme,
              style: AppTextStyles.bodyMedium(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
            const SizedBox(height: 12),
            _buildMeaning(context),
            const SizedBox(height: 12),
            Divider(height: 1, color: Theme.of(context).dividerColor),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  child: Container(
                    height: 3,
                    width: 3,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  transit.intensity.level,
                  style: AppTextStyles.captionRegular(context).copyWith(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(height: 1, color: Theme.of(context).dividerColor),
            const SizedBox(height: 16),
            _buildInsight(context, '💡', 'Guidance', transit.guidance),

            const SizedBox(height: 16),
            _buildInsight(context, '⚠', 'Watch out for', transit.watchOutFor),

            const SizedBox(height: 16),
            _buildInsight(context, '✦', 'Best use', transit.bestUse),
          ],
        ),
      ),
    );
  }

  Widget _buildTopRow(BuildContext context) {
    final color = StringColorUtil.getCategoryColor(transit.category);

    return Row(
      children: [
        // Category badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(
            transit.category.capitalize(),
            style: AppTextStyles.captionBold(
              context,
            ).copyWith(color: color, fontSize: 11),
          ),
        ),
        const SizedBox(width: 6),

        // Timing badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(
            transit.timing.label,
            style: AppTextStyles.captionRegular(context).copyWith(
              fontSize: 11,
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
        ),
        const Spacer(),

        // Orb
        Text(
          transit.intensity.orbDisplay,
          style: AppTextStyles.captionRegular(context).copyWith(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onTertiary,
          ),
        ),
      ],
    );
  }

  Widget _buildMeaning(BuildContext context) {
    return Text(
      transit.meaning,
      style: AppTextStyles.captionRegular(
        context,
      ).copyWith(color: Theme.of(context).colorScheme.onSecondary, height: 1.5),
    );
  }

  Widget _buildInsight(
    BuildContext context,
    String emoji,
    String label,
    String text,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 12)),
            const SizedBox(width: 6),
            Text(
              label.toUpperCase(),
              style: AppTextStyles.captionBold(context).copyWith(
                fontSize: 11,
                letterSpacing: 0.8,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          text,
          style: AppTextStyles.captionRegular(context).copyWith(
            color: Theme.of(context).colorScheme.onSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
