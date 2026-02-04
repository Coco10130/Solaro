import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/aspects_points_response_entity.dart';

class CalculatedPoints extends StatelessWidget {
  final AspectsPointsResponseEntity? aspects;

  const CalculatedPoints({super.key, this.aspects});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(),
        const SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            children: [
              _buildCalculatedPointsCard(
                PhosphorIcons.aperture(PhosphorIconsStyle.fill),
                aspects?.calculatedPoints[0].label ?? "Loading ...",
                aspects?.calculatedPoints[0].sign ?? "Loading ...",
              ),
              const SizedBox(width: 16),
              _buildCalculatedPointsCard(
                PhosphorIcons.magnet(PhosphorIconsStyle.fill),
                aspects?.calculatedPoints[1].label ?? "Loading ...",
                aspects?.calculatedPoints[1].sign ?? "Loading ...",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        'Calculated Points',
        style: AppTextStyles.headingSemiBold.copyWith(
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildCalculatedPointsCard(
    IconData icon,
    String heading,
    String data,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.secondaryBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.card,
                shape: BoxShape.circle,
              ),
              child: Icon(icon),
            ),
            const SizedBox(height: 16),
            Text(
              heading.toUpperCase(),
              style: AppTextStyles.bodySemiBold.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              data,
              style: AppTextStyles.subHeadingBold.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
