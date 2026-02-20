import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/auth/presentation/bloc/current_user/current_user_state.dart';
import 'package:flutter_application/features/settings/presentation/widgets/settings_card_background.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class UserCard extends StatelessWidget {
  final CurrentUserState currentUserState;

  const UserCard({super.key, required this.currentUserState});

  @override
  Widget build(BuildContext context) {
    final user = currentUserState.userEntity;

    return SettingsCardBackground(
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(
              user?.userImage ?? 'https://via.placeholder.com/150',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.fullName ?? 'Unknown User',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.subHeadingBold(context),
                ),
                Text(
                  user?.email ?? 'No email available',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyRegular(context).copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.secondaryBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              PhosphorIconsRegular.pencilSimple,
              color: AppColors.textSecondary,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}
