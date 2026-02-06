import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/color_util.dart';
import '../../../../core/utils/icon_utils.dart';
import '../../../../core/utils/text_util.dart';

class RelationshipTypeCard extends StatelessWidget {
  final String relationshipType;

  const RelationshipTypeCard({super.key, required this.relationshipType});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: StringColorUtil.getRelationshipTypeColor(
          relationshipType,
        ).shade50,
        border: Border.all(
          color: StringColorUtil.getRelationshipTypeColor(
            relationshipType,
          ).shade100,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: StringColorUtil.getRelationshipTypeColor(relationshipType),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                IconUtils.getRelationshipTypeIcon(
                  relationshipType,
                  isFill: true,
                ),
                size: 24,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'RELATIONSHIP TYPE',
                  style: AppTextStyles.captionSemiBold.copyWith(
                    color: StringColorUtil.getRelationshipTypeColor(
                      relationshipType,
                    ),
                  ),
                ),
                Text(
                  relationshipType.capitalize(),
                  style: AppTextStyles.subHeadingBold,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(
            "Libra x Aquarius",
            style: AppTextStyles.bodyBold.copyWith(
              color: StringColorUtil.getRelationshipTypeColor(
                relationshipType,
              ).shade700,
            ),
          ),
        ],
      ),
    );
  }
}
