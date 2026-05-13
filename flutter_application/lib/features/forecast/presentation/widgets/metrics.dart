import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/text_util.dart';
import '../bloc/metrics/metrics_state.dart';

class Metrics extends StatelessWidget {
  final MetricsState state;

  const Metrics({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final String date = DateFormat("MMM dd, yyyy").format(now);

    return Column(
      children: [
        _buildHeading(context, date),
        const SizedBox(height: 16),
        _buildGrid(context),
      ],
    );
  }

  Widget _buildGrid(BuildContext context) {
    final item = state.metricsEntity;

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _buildMetricCard(context, "life path", item?.lifePath.toString() ?? ''),
        _buildMetricCard(context, "destiny", item?.destiny.toString() ?? ''),
        _buildMetricCard(context, "soul urge", item?.soulUrge.toString() ?? ''),
        _buildMetricCard(
          context,
          "personality",
          item?.personality.toString() ?? '',
        ),
        _buildMetricCard(context, "maturity", item?.maturity.toString() ?? ''),
        _buildMetricCard(context, "balance", item?.balance.toString() ?? ''),
      ],
    );
  }

  Widget _buildMetricCard(BuildContext context, String heading, String value) {
    final isLoading = state.status == MetricsStateStatus.loading;
    final isSuccess = state.status == MetricsStateStatus.success;

    return ZoomIn(
      delay: const Duration(milliseconds: 200),
      child: Container(
        width: (MediaQuery.of(context).size.width - 32 - 32) / 3,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              heading.toUpperCase(),
              style: AppTextStyles.captionBold(context).copyWith(
                fontSize: 10,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
            const SizedBox(height: 12),
            isLoading
                ? CircularProgressIndicator.adaptive()
                : isSuccess
                ? Text(
                    value,
                    style: AppTextStyles.headingMedium(context).copyWith(
                      height: 0.9,
                      fontSize: 32,
                      color: _getValueColor(heading),
                    ),
                  )
                : Icon(
                    PhosphorIcons.xCircle(PhosphorIconsStyle.regular),
                    color: _getValueColor(heading),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeading(BuildContext context, String date) {
    String? retrograde;
    switch (state.status) {
      case MetricsStateStatus.loading:
        retrograde = "Loading";
        break;
      case MetricsStateStatus.failure:
        retrograde = "Unknown";
        break;
      case MetricsStateStatus.success:
        retrograde = "${state.metricsEntity?.activeRetrograde.capitalize()}";
        break;
      default:
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Row(
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(date, style: AppTextStyles.headingMedium(context)),
          ),
          const Spacer(),
          const SizedBox(width: 16),
          FadeInRight(
            delay: const Duration(milliseconds: 100),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(500),
              ),
              child: Text(
                "$retrograde Retrograde",
                style: AppTextStyles.captionBold(
                  context,
                ).copyWith(color: Theme.of(context).colorScheme.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getValueColor(String heading) {
    switch (heading) {
      case 'life path':
        return Colors.blue;
      case 'destiny':
        return Colors.pink;
      case 'soul urge':
        return Colors.purple;
      case 'personality':
        return Colors.cyan;
      case 'maturity':
        return Colors.orange;
      case 'balance':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
