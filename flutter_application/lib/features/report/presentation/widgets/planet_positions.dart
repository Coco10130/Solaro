import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/color_util.dart';
import '../../../../core/utils/icon_utils.dart';
import '../../../../core/utils/text_util.dart';
import '../../domain/entity/planet_positions_response_entity.dart';
import '../bloc/planet_positions/planet_positions_state.dart';
import 'report_section_title.dart';

class PlanetPositions extends StatelessWidget {
  final PlanetPositionsState state;

  const PlanetPositions({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final meta = state.planetPositionsResponseEntity?.meta;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              const ReportSectionTitle(title: 'Planet Positions'),
              const Spacer(),
              if (meta != null)
                FadeInRight(
                  delay: const Duration(milliseconds: 100),
                  child: Text(
                    '${meta.houseSystem} • ${meta.system}'.toUpperCase(),
                    style: AppTextStyles.captionSemiBold(
                      context,
                    ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        switch (state.status) {
          PlanetPositionsStateStatus.loading => _buildLoading(context),
          PlanetPositionsStateStatus.failure => _buildError(context),
          PlanetPositionsStateStatus.success => _buildSuccess(context),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    final base = Theme.of(context).colorScheme.surface;
    final highlight = Theme.of(context).cardColor;

    return Column(
      children: List.generate(5, (i) {
        return Column(
          children: [
            _buildShimmerItem(context, base, highlight),
            if (i != 4) const SizedBox(height: 16),
          ],
        );
      }),
    );
  }

  Widget _buildShimmerItem(BuildContext context, Color base, Color highlight) {
    return Row(
      children: [
        Shimmer.fromColors(
          baseColor: base,
          highlightColor: highlight,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(shape: BoxShape.circle, color: base),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 14,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: base,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 14,
                    width: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: base,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Container(
                    height: 12,
                    width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: base,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 12,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: base,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildError(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 40,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(
            'Failed to load planet positions',
            style: AppTextStyles.subHeadingSemiBold(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Please try again later.',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSuccess(BuildContext context) {
    final planets = state.planetPositionsResponseEntity?.planetPositions ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Column(
            children: [
              for (int i = 0; i < planets.length; i++) ...[
                FadeInLeft(
                  delay: Duration(milliseconds: 100 + 100 * i),
                  child: _buildPlanetItemCard(context, planets[i]),
                ),
                if (i != planets.length - 1)
                  Divider(color: Theme.of(context).dividerColor, height: 24),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlanetItemCard(
    BuildContext context,
    PlanetPositionsEntity item,
  ) {
    final planetColor = StringColorUtil.planetColor(item.planet);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? Color.alphaBlend(
                      planetColor.withValues(alpha: 0.15),
                      Theme.of(context).scaffoldBackgroundColor,
                    )
                  : planetColor.shade50,
            ),
            child: Icon(
              IconUtils.getPlanetIcon(item.planet),
              color: planetColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      item.planet.capitalize(),
                      style: AppTextStyles.subHeadingSemiBold(context),
                    ),
                    const Spacer(),
                    Text(
                      item.sign,
                      style: AppTextStyles.subHeadingRegular(context),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      item.role,
                      style: AppTextStyles.captionRegular(context),
                    ),
                    const Spacer(),
                    Text(
                      item.dms,
                      style: AppTextStyles.captionRegular(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
