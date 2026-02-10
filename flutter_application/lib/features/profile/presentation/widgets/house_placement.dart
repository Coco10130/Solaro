import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/profile/domain/entity/house_placement_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/text_util.dart';

class HousePlacement extends StatelessWidget {
  final List<HousePlacementEntity>? housePlacement;

  const HousePlacement({super.key, required this.housePlacement});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildHousePlacementList(),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FadeInLeft(
        delay: const Duration(milliseconds: 100),
        child: Text("House Placements", style: AppTextStyles.headingMedium),
      ),
    );
  }

  Widget _buildHousePlacementList() {
    final list = housePlacement ?? [];
    final itemCount = list.length > 3 ? 3 : list.length;

    return Column(
      children: List.generate(
        itemCount,
        (index) => Column(
          children: [
            _buildHousePlacementCard(list[index], index),
            if (index != itemCount - 1) const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildHousePlacementCard(HousePlacementEntity placement, int index) {
    return FadeInLeft(
      delay: Duration(milliseconds: 100 * index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          children: [
            Text(
              placement.roman,
              style: AppTextStyles.captionBold.copyWith(
                color: AppColors.textTertiary,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(child: _buildCardContent(placement)),
            const SizedBox(width: 16),
            _buildStatus(placement.theme),
            const SizedBox(width: 16),
            Icon(
              PhosphorIconsRegular.caretRight,
              color: AppColors.textTertiary,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardContent(HousePlacementEntity placement) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(placement.name, style: AppTextStyles.subHeadingBold),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              placement.sign,
              style: AppTextStyles.bodyRegular.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              "•",
              style: AppTextStyles.bodyRegular.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              placement.planets.isNotEmpty
                  ? placement.planets.map((p) => p.capitalize()).join(", ")
                  : "Empty House",
              style: AppTextStyles.bodyRegular.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatus(String theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.secondaryBackground,
      ),
      child: Center(
        child: Text(
          theme.toUpperCase(),
          style: AppTextStyles.captionBold.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
