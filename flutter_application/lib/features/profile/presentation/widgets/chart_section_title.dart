import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

class ChartSectionTitle extends StatelessWidget {
  final String title;
  final IconData? icon;
  final bool showIcon;

  const ChartSectionTitle({
    super.key,
    required this.title,
    this.icon,
    this.showIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(title, style: AppTextStyles.headingMedium(context)),
          ),
          const Spacer(),
          showIcon
              ? FadeInRight(
                  delay: const Duration(milliseconds: 100),
                  child: Icon(
                    PhosphorIconsRegular.chartBar,
                    color: AppColors.textSecondary,
                    size: 16,
                  ),
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
