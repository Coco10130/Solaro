import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../../../../core/utils/color_util.dart';
import '../../../../core/utils/icon_utils.dart';
import '../../../../core/utils/text_util.dart';
import '../../domain/entity/aspects_points_response_entity.dart';
import '../bloc/aspects_points/aspects_points_state.dart';
import 'report_section_title.dart';

class Aspects extends StatelessWidget {
  final AspectsPointsState state;

  const Aspects({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ─── Always visible title ─────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              const ReportSectionTitle(title: 'Aspects'),
              const Spacer(),
              Icon(
                PhosphorIcons.funnel(PhosphorIconsStyle.regular),
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        switch (state.status) {
          AspectsPointsStateStatus.loading => _buildLoading(context),
          AspectsPointsStateStatus.error => _buildError(context),
          AspectsPointsStateStatus.success => _buildSuccess(context),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    final highlight = Theme.of(context).cardColor;

    return Column(
      children: List.generate(
        4,
        (i) => Padding(
          padding: EdgeInsets.only(bottom: i != 3 ? 16 : 0),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: highlight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 70,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 30,
                        child: CustomShimmer(
                          width: 40,
                          height: 40,
                          radius: 500,
                        ),
                      ),
                      CustomShimmer(width: 40, height: 40, radius: 500),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomShimmer(width: 120, height: 12, radius: 12),
                      const SizedBox(height: 8),
                      CustomShimmer(width: 80, height: 12, radius: 12),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                CustomShimmer(width: 80, height: 24, radius: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Error ───────────────────────────────────────────────────────────────

  Widget _buildError(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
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
            'Failed to load aspects',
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

  // ─── Success ─────────────────────────────────────────────────────────────

  Widget _buildSuccess(BuildContext context) {
    final aspects = state.aspectsPointsResponseEntity?.aspects ?? [];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: aspects.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, i) => FadeInLeft(
        delay: Duration(milliseconds: 100 + 100 * i),
        child: _buildAspectCard(context, aspects[i]),
      ),
    );
  }

  // ─── Card ─────────────────────────────────────────────────────────────────

  Widget _buildAspectCard(BuildContext context, AspectsEntity aspect) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Stack(
              children: [
                Positioned(
                  left: 30,
                  child: _buildPlanetContainer(
                    isDark,
                    context,
                    aspect.between[1],
                  ),
                ),
                _buildPlanetContainer(isDark, context, aspect.between[0]),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  aspect.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyBold(context),
                ),
                Text(
                  '${aspect.type.capitalize()} • ${aspect.orbDisplay}',
                  style: AppTextStyles.captionRegular(context),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.green.withValues(alpha: 0.2)
                  : Colors.green.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              aspect.aspect.toUpperCase(),
              style: AppTextStyles.captionBold(
                context,
              ).copyWith(color: Colors.green, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanetContainer(
    bool isDark,
    BuildContext context,
    String planet,
  ) {
    final planetColor = StringColorUtil.planetColor(planet);

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isDark
            ? Color.alphaBlend(
                planetColor.withValues(alpha: 0.15),
                Theme.of(context).scaffoldBackgroundColor,
              )
            : planetColor.shade50,
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).scaffoldBackgroundColor,
          width: 2,
        ),
      ),
      child: Center(
        child: Icon(
          IconUtils.getPlanetIcon(planet),
          color: planetColor,
          size: 20,
        ),
      ),
    );
  }
}
