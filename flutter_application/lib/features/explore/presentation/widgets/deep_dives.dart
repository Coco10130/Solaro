import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/explore/domain/entity/deep_dives_entity.dart';
import 'package:flutter_application/features/explore/presentation/widgets/explore_section_title.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class DeepDives extends StatelessWidget {
  const DeepDives({super.key});

  final List<DeepDivesEntity> items = const [
    DeepDivesEntity(
      heading: "Career & Vocation",
      description: "Mid heaven analysis",
      price: "\$39",
    ),
    DeepDivesEntity(
      heading: "Karmic Lessons",
      description: "Saturn Return",
      price: "\$25",
    ),
    DeepDivesEntity(
      heading: "Health",
      description: "Vitality & Wellness",
      price: "\$25",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExploreSectionTitle(title: "Deep Dives"),
        const SizedBox(height: 16),
        Column(
          children: List.generate(items.length * 2 - 1, (index) {
            if (index.isEven) {
              final itemIndex = index ~/ 2;
              return FadeInLeft(
                delay: Duration(milliseconds: 100 + 100 * itemIndex),
                child: _buildDeepDivesCard(context, items[itemIndex]),
              );
            } else {
              return SizedBox(height: 16);
            }
          }),
        ),
      ],
    );
  }

  Widget _buildDeepDivesCard(BuildContext context, DeepDivesEntity item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondaryBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: _getIconColor(item.heading),
            ),
            child: Center(
              child: Icon(
                _getIconData(item.heading),
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.heading, style: AppTextStyles.bodySemiBold(context)),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: AppTextStyles.captionRegular(
                    context,
                  ).copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              item.price,
              style: AppTextStyles.captionRegular(
                context,
              ).copyWith(height: 0.9),
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            PhosphorIconsRegular.caretRight,
            size: 16,
            color: AppColors.textTertiary,
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String heading) {
    switch (heading) {
      case "Career & Vocation":
        return PhosphorIconsRegular.briefcase;
      case "Karmic Lessons":
        return PhosphorIconsRegular.arrowClockwise;
      case "Health":
        return PhosphorIconsRegular.heartbeat;
      default:
        return PhosphorIconsRegular.info;
    }
  }

  MaterialColor _getIconColor(String heading) {
    switch (heading) {
      case "Career & Vocation":
        return Colors.green;
      case "Karmic Lessons":
        return Colors.blue;
      case "Health":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
