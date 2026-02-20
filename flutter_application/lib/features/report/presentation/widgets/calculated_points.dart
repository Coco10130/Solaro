import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/aspects_points_response_entity.dart';

class CalculatedPoints extends StatelessWidget {
  final AspectsPointsResponseEntity? aspects;

  const CalculatedPoints({super.key, this.aspects});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            children: [
              _buildCalculatedPointsCard(
                context,
                PhosphorIcons.aperture(PhosphorIconsStyle.fill),
                aspects?.calculatedPoints[0].label ?? "Loading ...",
                aspects?.calculatedPoints[0].sign ?? "Loading ...",
              ),
              const SizedBox(width: 16),
              _buildCalculatedPointsCard(
                context,
                PhosphorIcons.magnet(PhosphorIconsStyle.fill),
                aspects?.calculatedPoints[1].label ?? "Loading ...",
                aspects?.calculatedPoints[1].sign ?? "Loading ...",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        'Calculated Points',
        style: AppTextStyles.headingSemiBold(
          context,
        ).copyWith(fontStyle: FontStyle.italic),
      ),
    );
  }

  Widget _buildCalculatedPointsCard(
    BuildContext context,
    IconData icon,
    String heading,
    String data,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon),
            ),
            const SizedBox(height: 16),
            Text(
              heading.toUpperCase(),
              style: AppTextStyles.bodySemiBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            ),
            const SizedBox(height: 4),
            Text(
              data,
              style: AppTextStyles.subHeadingBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
