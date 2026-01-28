import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';

class UserDataCard extends StatelessWidget {
  const UserDataCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildDatePlaceTime()],
    );
  }

  Widget _buildDatePlaceTime() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryDefault,
          ),
          child: Center(
            child: Text(
              "Sc",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('San Francisco, CA', style: AppTextStyles.subHeadingSemiBold),
            Text(
              'OCT 24, 1995 • 10:42 AM',
              style: AppTextStyles.captionSemiBold,
            ),
          ],
        ),
      ],
    );
  }
}
