import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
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
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildPlanetList(),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(
              'Planet Positions',
              style: AppTextStyles.headingSemiBold.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const Spacer(),
          FadeInRight(
            delay: const Duration(milliseconds: 100),
            child: Text(
              "${items?.meta.houseSystem} • ${items?.meta.system} "
                  .toUpperCase(),
              style: AppTextStyles.captionSemiBold.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanetList() {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          for (int i = 0; i < (items?.planetPositions.length ?? 0); i++)
            FadeInLeft(
              delay: Duration(milliseconds: 100 + 100 * i),
              child: Column(
                children: [
                  _buildPlanetItemCard(items!.planetPositions[i]),
                  if (i != items!.planetPositions.length - 1)
                    Divider(color: AppColors.borderLight, height: 24),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPlanetItemCard(PlanetPositionsEntity item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: StringColorUtil.planetColor(item.planet).shade50,
            ),
            child: Icon(
              IconUtils.getPlanetIcon(item.planet),
              color: StringColorUtil.planetColor(item.planet),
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
                      style: AppTextStyles.subHeadingSemiBold,
                    ),
                    const Spacer(),
                    Text(item.sign, style: AppTextStyles.subHeadingRegular),
                  ],
                ),
                Row(
                  children: [
                    Text(item.role, style: AppTextStyles.captionRegular),
                    const Spacer(),
                    Text(item.dms, style: AppTextStyles.captionRegular),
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
