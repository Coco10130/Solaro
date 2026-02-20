import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/report/domain/entity/planet_positions_response_entity.dart';

import '../../../../core/utils/color_util.dart';
import '../../../../core/utils/icon_utils.dart';

class PlanetPositions extends StatelessWidget {
  final PlanetPositionsResponseEntity? items;

  const PlanetPositions({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        _buildPlanetList(context),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(
              'Planet Positions',
              style: AppTextStyles.headingSemiBold(
                context,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
          ),
          const Spacer(),
          FadeInRight(
            delay: const Duration(milliseconds: 100),
            child: Text(
              "${items?.meta.houseSystem} • ${items?.meta.system} "
                  .toUpperCase(),
              style: AppTextStyles.captionSemiBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanetList(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          for (int i = 0; i < (items?.planetPositions.length ?? 0); i++)
            FadeInLeft(
              delay: Duration(milliseconds: 100 + 100 * i),
              child: Column(
                children: [
                  _buildPlanetItemCard(context, items!.planetPositions[i]),
                  if (i != items!.planetPositions.length - 1)
                    Divider(color: Theme.of(context).dividerColor, height: 24),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPlanetItemCard(
    BuildContext context,
    PlanetPositionsEntity item,
  ) {
    final planetColor = StringColorUtil.planetColor(item.planet);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? planetColor.withValues(alpha: 0.2)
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
