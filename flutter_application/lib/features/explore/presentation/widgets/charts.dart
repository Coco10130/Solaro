import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/explore/domain/entity/charts_entity.dart';
import 'package:flutter_application/features/explore/presentation/widgets/explore_section_title.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class Charts extends StatelessWidget {
  const Charts({super.key});

  final List<ChartsEntity> items = const [
    ChartsEntity(heading: "Natal Chart", subheading: "Cosmic blueprint"),
    ChartsEntity(heading: "Synastry", subheading: "Relationships"),
    ChartsEntity(heading: "Transits", subheading: "Future trends"),
    ChartsEntity(heading: "12 Houses", subheading: "Life Sectors"),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExploreSectionTitle(title: "Charts", showSeeAll: true),
        const SizedBox(height: 16),
        MasonryGridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          itemBuilder: (context, index) {
            return ZoomIn(
              delay: Duration(milliseconds: 100 + 100 * index),
              child: _buildChartsCard(context, items[index]),
            );
          },
        ),
      ],
    );
  }

  Widget _buildChartsCard(BuildContext context, ChartsEntity item) {
    final iconColor = _getIconColor(item.heading);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark
                  ? iconColor.withValues(alpha: 0.2)
                  : iconColor.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(_getIconData(item.heading), size: 20, color: iconColor),
          ),
          const SizedBox(height: 12),
          Text(item.heading, style: AppTextStyles.bodySemiBold(context)),
          Text(item.subheading, style: AppTextStyles.captionRegular(context)),
        ],
      ),
    );
  }

  IconData _getIconData(String heading) {
    switch (heading) {
      case "Natal Chart":
        return PhosphorIconsRegular.infinity;
      case "Synastry":
        return PhosphorIconsFill.heart;
      case "Transits":
        return PhosphorIconsFill.planet;
      case "12 Houses":
        return PhosphorIconsFill.chartBar;
      default:
        return PhosphorIconsFill.info;
    }
  }

  MaterialColor _getIconColor(String heading) {
    switch (heading) {
      case "Natal Chart":
        return Colors.blue;
      case "Synastry":
        return Colors.red;
      case "Transits":
        return Colors.purple;
      case "12 Houses":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
