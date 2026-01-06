import 'package:flutter/widgets.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/profile/presentation/widgets/section_background.dart';

class GoalsAndInterestCard extends StatelessWidget {
  const GoalsAndInterestCard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> goalsAndInterests = [
      "❤️ Find my perfect match",
      "💞 Improve relationship with my partner",
      "😊 Understand myself and others better",
    ];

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
          const SizedBox(height: 4),
          ...goalsAndInterests.map((gAndI) {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                gAndI,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            );
          }),
        ],
      ),
    );
  }
}
