import 'package:flutter/widgets.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/profile/presentation/widgets/section_background.dart';

class FocusAreas extends StatelessWidget {
  const FocusAreas({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> focusArea = [
      "💼 Business",
      "👨‍👩‍👧‍👦 Family",
      "❤️ Love",
      "💵 Finance",
      "❤️‍🩹 Wellness",
    ];

    return SectionBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Focus Areas',
            style: AppTextStyles.bodyMediumSemiBold.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16, // horizontal gap
            runSpacing: 12, // vertical gap
            children: focusArea.map((area) => _focusAreaCard(area)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _focusAreaCard(String info) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(500),
        color: AppColors.surface,
      ),
      child: Text(info, style: TextStyle(color: AppColors.textSecondary)),
    );
  }
}
