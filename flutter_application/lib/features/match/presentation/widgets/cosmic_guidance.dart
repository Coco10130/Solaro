import 'package:flutter/material.dart';
import 'package:flutter_application/features/match/domain/entity/compatibility_data_entity.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class CosmicGuidance extends StatelessWidget {
  final CosmicTipEntity cosmicTip;

  const CosmicGuidance({super.key, required this.cosmicTip});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'COSMIC GUIDANCE',
          style: AppTextStyles.bodyBold(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Theme.of(context).cardColor,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Icon(PhosphorIconsFill.plant, color: Colors.white),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tip for Success',
                      style: AppTextStyles.subHeadingSemiBold(context),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      cosmicTip.text,
                      style: AppTextStyles.bodyRegular(context).copyWith(
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
