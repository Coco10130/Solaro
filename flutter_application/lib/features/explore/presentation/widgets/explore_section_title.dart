import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';

class ExploreSectionTitle extends StatelessWidget {
  final String title;
  final bool? showSeeAll;
  final VoidCallback? onTap;

  const ExploreSectionTitle({
    super.key,
    this.showSeeAll = false,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles.headingSemiBold)),
          if (showSeeAll == true)
            GestureDetector(
              onTap: onTap,
              child: Text(
                "See All",
                style: AppTextStyles.captionMedium.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
