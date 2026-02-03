import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class UserDetailsEdit extends StatelessWidget {
  const UserDetailsEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('San Francisco CA', style: AppTextStyles.subHeadingBold),
            const SizedBox(height: 2),
            Text(
              "Oct 24, 1995 • 10:42 AM",
              style: AppTextStyles.bodyRegular.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const Spacer(),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // color: AppColors.secondaryBackground
          ),
          child: Icon(
            PhosphorIconsRegular.pen,
            size: 16,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
