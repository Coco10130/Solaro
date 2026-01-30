import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/place_entity.dart';

class PlacesCard extends StatelessWidget {
  final PlaceEntity place;

  const PlacesCard({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            PhosphorIconsRegular.mapPin,
            color: AppColors.primary,
            size: 16,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(place.name, style: AppTextStyles.bodySemiBold),
              if (place.name != '') ...[
                const SizedBox(height: 2),
                Text(
                  place.name,
                  style: AppTextStyles.captionRegular.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
        Icon(
          PhosphorIconsRegular.caretRight,
          color: AppColors.textTertiary,
          size: 14,
        ),
      ],
    );
  }
}
