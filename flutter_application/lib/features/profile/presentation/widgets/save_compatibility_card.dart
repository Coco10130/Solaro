import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/image_fallback.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';
import 'package:flutter_application/features/profile/domain/entity/saved_compatibility_entity.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SaveCompatibilityCard extends StatelessWidget {
  final SavedCompatibilityEntity entity;

  const SaveCompatibilityCard({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/saved-matches-info-card');
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            _picture(entity.personA ?? entity.personB),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entity.personA?.name ?? entity.personB?.name ?? "Guest",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  _subHeading(),
                ],
              ),
            ),
            Text(
              '${entity.summary.totalScore}%',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _picture(PersonDataEntity? data) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.card),
      child: ClipOval(
        child: data?.image != null
            ? Image.network(
                data!.image!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return ImageFallback(
                    icon: PhosphorIcons.user(),
                    color: AppColors.primary,
                    size: 24,
                  );
                },
              )
            : ImageFallback(
                icon: PhosphorIcons.user(),
                color: AppColors.primary,
                size: 24,
              ),
      ),
    );
  }

  Widget _subHeading() {
    return Row(
      children: [
        Text(
          entity.summary.zodiacPairing,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
        const SizedBox(width: 4),
        Container(
          height: 4,
          width: 4,
          decoration: BoxDecoration(
            color: AppColors.textSecondary,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          TimeUtils.timeAgo(entity.createdAt),
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
