import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

class SectionTitleQuickAdd extends StatelessWidget {
  final String title;

  const SectionTitleQuickAdd({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.captionBold.copyWith(
          color: AppColors.textTertiary,
        ),
      ),
    );
  }
}
