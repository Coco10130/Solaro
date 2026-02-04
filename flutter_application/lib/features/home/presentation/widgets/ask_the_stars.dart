import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AskTheStars extends StatelessWidget {
  const AskTheStars({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondaryBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: Assets.images.askTheStarsImage.provider(),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          FadeIn(
            delay: const Duration(milliseconds: 300),
            child: Text(
              'Ask the stars ...',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const Spacer(),
          const SizedBox(width: 12),
          FadeInRight(
            delay: const Duration(milliseconds: 100),
            child: Icon(
              PhosphorIcons.sparkle(PhosphorIconsStyle.regular),
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
