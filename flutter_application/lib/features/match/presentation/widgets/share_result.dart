import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ShareResult extends StatelessWidget {
  const ShareResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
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
                style: AppTextStyles.subHeadingSemiBold,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Insights become more meaningful when discovered together.',
            style: AppTextStyles.bodyRegular.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          PrimaryButton(label: 'Share Result', onTap: () {}),
        ],
      ),
    );
  }
}
