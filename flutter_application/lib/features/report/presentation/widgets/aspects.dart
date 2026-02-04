import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/report/domain/entity/aspects_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class Aspects extends StatelessWidget {
  final List<AspectsEntity> aspects;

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
    return Column(
      children:
          aspects
              .expand(
                (aspect) => [
                  _buildAspectCard(aspect),
                  const SizedBox(height: 12),
                ],
              )
              .toList()
            ..removeLast(),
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
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryDefault,
              shape: BoxShape.circle,
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(aspect.heading, style: AppTextStyles.bodyBold),
              Text(aspect.subHeading, style: AppTextStyles.captionRegular),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                aspect.status.toUpperCase(),
                style: AppTextStyles.captionBold.copyWith(color: Colors.green),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
