import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/natal_chart_entity.dart';

class ChartCard extends StatelessWidget {
  final NatalChartEntity natalCharts;

  const ChartCard({super.key, required this.natalCharts});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: natalCharts.color.withValues(alpha: 0.08)),
        color: natalCharts.color.withValues(alpha: 0.03),
      ),
      child: Column(
        children: [
          Icon(natalCharts.icon, color: natalCharts.color.shade700, size: 20),
          const SizedBox(height: 16),
          Text(
            natalCharts.planet.toUpperCase(),
            style: AppTextStyles.captionSemiBold.copyWith(
              color: natalCharts.color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            natalCharts.value,
            style: AppTextStyles.subHeadingSemiBold.copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
