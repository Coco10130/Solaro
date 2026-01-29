import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/forecast/domain/entity/metrics_entity.dart';
import 'package:intl/intl.dart';

class Metrics extends StatelessWidget {
  final List<MetricsEntity> item;

  const Metrics({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final String date = DateFormat("MMM dd, yyyy").format(now);

    return Column(
      children: [
        _buildHeading(date),
        const SizedBox(height: 16),
        _buildGrid(context),
      ],
    );
  }

  Widget _buildHeading(String date) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Row(
        children: [
          Text(date, style: AppTextStyles.headingMedium),
          const Spacer(),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(500),
            ),
            child: Text(
              'Mercury Retrograde',
              style: AppTextStyles.captionBold.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: item
          .map((metric) => _buildMetricCard(context, metric))
          .toList(),
    );
  }

  Widget _buildMetricCard(BuildContext context, MetricsEntity metric) {
    return Container(
      width: (MediaQuery.of(context).size.width - 32 - 32) / 3,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondaryBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            metric.heading.toUpperCase(),
            style: AppTextStyles.captionBold.copyWith(
              fontSize: 10,
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            metric.value,
            style: AppTextStyles.headingMedium.copyWith(
              height: 0.9,
              fontSize: 32,
              color: _getValueColor(metric.heading),
            ),
          ),
        ],
      ),
    );
  }

  Color _getValueColor(String heading) {
    switch (heading) {
      case "Life Path":
        return Colors.blue;
      case "Destiny":
        return Colors.pink;
      case "Soul":
        return Colors.purple;
      case "Personality":
        return Colors.cyan;
      case "Maturity":
        return Colors.orange;
      case "Balance":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
