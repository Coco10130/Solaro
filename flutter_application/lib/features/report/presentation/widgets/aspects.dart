import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/color_util.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/report/domain/entity/aspects_points_response_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../core/utils/icon_utils.dart';

class Aspects extends StatelessWidget {
  final AspectsPointsResponseEntity? aspects;

  const Aspects({super.key, required this.aspects});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildAspectsList(),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Text(
            'Aspects',
            style: AppTextStyles.headingSemiBold.copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
          const Spacer(),
          Icon(
            PhosphorIcons.funnel(PhosphorIconsStyle.regular),
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildAspectsList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: aspects?.aspects.length ?? 0,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final aspect = aspects!.aspects[index];
        return FadeInLeft(
          delay: Duration(milliseconds: 100 + 100 * index),
          child: _buildAspectCard(aspect),
        );
      },
    );
  }

  Widget _buildAspectCard(AspectsEntity aspect) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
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
                  child: _buildPlanetContainer(
                    aspect.between[1],
                  ), // Second planet
                ),
                _buildPlanetContainer(aspect.between[0]),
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
                  style: AppTextStyles.bodyBold,
                ),
                Text(
                  "${aspect.type.capitalize()} • ${aspect.orbDisplay}",
                  style: AppTextStyles.captionRegular,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                aspect.aspect.toUpperCase(),
                style: AppTextStyles.captionBold.copyWith(color: Colors.green),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanetContainer(String planet) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: StringColorUtil.planetColor(planet).shade50,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.background, width: 2),
      ),
      child: Center(
        child: Icon(
          IconUtils.getPlanetIcon(planet),
          color: StringColorUtil.planetColor(planet),
          size: 20,
        ),
      ),
    );
  }
}
