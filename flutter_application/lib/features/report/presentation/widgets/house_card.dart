import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

class HouseCard extends StatelessWidget {
  final String roman;
  final String dms;
  final String sign;

  const HouseCard({
    super.key,
    required this.roman,
    required this.dms,
    required this.sign,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        color: AppColors.secondaryBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "$roman House".toUpperCase(),
                style: AppTextStyles.captionBold.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              const Spacer(),
              Text(
                dms,
                style: AppTextStyles.captionBold.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(sign, style: AppTextStyles.subHeadingSemiBold),
        ],
      ),
    );
  }
}
