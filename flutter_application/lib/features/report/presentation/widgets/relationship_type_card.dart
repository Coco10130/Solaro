import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/color_util.dart';
import '../../../../core/utils/icon_utils.dart';
import '../../../../core/utils/text_util.dart';
import '../../domain/entity/compatibility_data_entity.dart';

class RelationshipTypeCard extends StatelessWidget {
  final SummaryEntity summaryEntity;

  const RelationshipTypeCard({super.key, required this.summaryEntity});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final relationshipColor = StringColorUtil.getRelationshipTypeColor(
      summaryEntity.relationshipType,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isDark
            ? relationshipColor.withValues(alpha: 0.2)
            : relationshipColor.shade50,
        border: Border.all(
          color: isDark
              ? relationshipColor.withValues(alpha: 0.2)
              : relationshipColor.shade100,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: relationshipColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                IconUtils.getRelationshipTypeIcon(
                  summaryEntity.relationshipType,
                  isFill: true,
                ),
                size: 24,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'RELATIONSHIP TYPE',
                  style: AppTextStyles.captionSemiBold(
                    context,
                  ).copyWith(color: relationshipColor),
                ),
                Text(
                  summaryEntity.relationshipType.capitalize(),
                  style: AppTextStyles.subHeadingBold(context),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                summaryEntity.zodiacPairing == "Not Provided x Not Provided"
                    ? "Compatibility Report"
                    : summaryEntity.zodiacPairing,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyBold(
                  context,
                ).copyWith(color: relationshipColor.shade700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
