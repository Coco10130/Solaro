import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Profile',
          style: AppTextStyles.headingSemiBold(context).copyWith(
            fontStyle: FontStyle.italic,
            fontSize: 32,
          ),
        ),
        const Spacer(),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: () {
            context.push('/settings');
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.secondaryBackground,
            ),
            child: Icon(
              PhosphorIconsRegular.gear,
              size: 16,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
