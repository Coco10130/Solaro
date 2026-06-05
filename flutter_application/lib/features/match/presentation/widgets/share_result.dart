import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ShareResult extends StatelessWidget {
  const ShareResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(PhosphorIconsRegular.user),
              const SizedBox(width: 16),
              Text(
                'Unlock Full Potential',
                style: AppTextStyles.subHeadingSemiBold(context),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Insights become more meaningful when discovered together.',
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
          const SizedBox(height: 16),
          PrimaryButton(label: 'Share Result', onTap: () {}),
        ],
      ),
    );
  }
}
