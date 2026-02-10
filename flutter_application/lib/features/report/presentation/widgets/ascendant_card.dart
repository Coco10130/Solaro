import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

class AscendantCard extends StatelessWidget {
  final String sign;
  final String label;
  final String dms;

  const AscendantCard({
    super.key,
    required this.label,
    required this.sign,
    required this.dms,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryDefault,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ascendant (rising)".toUpperCase(),
                      style: AppTextStyles.captionBold.copyWith(
                        color: Color(0xFFA0A0B8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      sign,
                      style: AppTextStyles.headingSemiBold.copyWith(
                        color: Colors.white,
                        fontSize: 32,
                        height: 0.9,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              BounceIn(
                delay: const Duration(milliseconds: 200),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(500),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Icon(
                    PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
                    color: AppColors.background,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(height: 1, color: Colors.white10),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                label,
                style: AppTextStyles.captionRegular.copyWith(
                  color: Color(0xFFA0A0B8),
                ),
              ),
              const Spacer(),
              Text(
                dms,
                style: AppTextStyles.captionRegular.copyWith(
                  color: Color(0xFFA0A0B8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
