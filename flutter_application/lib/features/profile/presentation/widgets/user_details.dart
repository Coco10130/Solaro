import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';

class UserDetails extends StatelessWidget {
  const UserDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('San Francisco CA', style: AppTextStyles.subHeadingBold(context)),
            const SizedBox(height: 2),
            Text(
              "Oct 24, 1995 • 10:42 AM",
              style: AppTextStyles.bodyRegular(context).copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const Spacer(),
        const SizedBox(width: 16),
      ],
    );
  }
}
