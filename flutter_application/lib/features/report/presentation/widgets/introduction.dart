import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';

class Introduction extends StatelessWidget {
  const Introduction({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInLeft(
          delay: const Duration(milliseconds: 100),
          child: Text(
            'Introduction to Your Birth Chart',
            style: AppTextStyles.headingSemiBold(
              context,
            ).copyWith(fontStyle: FontStyle.italic),
          ),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: const Duration(milliseconds: 200),
          child: Text(
            "This report provides a detailed analysis of the sky at the exact moment of your birth. Your natal chart is a blueprint of your soul, mapping the position of the planets, the sign of the zodiac they were in, and the relationships they formed with one another.",
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
        ),
        const SizedBox(height: 16),
        _buildChartOverview(context),
      ],
    );
  }

  Widget _buildChartOverview(BuildContext context) {
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: Container(
        width: double.infinity,
        height: 180,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            'Chart Overview',
            style: AppTextStyles.subHeadingMedium(
              context,
            ).copyWith(color: Colors.white, fontStyle: FontStyle.italic),
          ),
        ),
      ),
    );
  }
}
