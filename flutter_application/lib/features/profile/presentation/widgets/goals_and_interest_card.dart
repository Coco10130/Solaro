import 'package:flutter/widgets.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/profile/presentation/widgets/section_background.dart';

class GoalsAndInterestCard extends StatelessWidget {
  const GoalsAndInterestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gaols & Interest',
            style: AppTextStyles.bodyMediumSemiBold.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
