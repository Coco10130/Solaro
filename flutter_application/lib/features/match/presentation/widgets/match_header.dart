import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';

class MatchHeader extends StatelessWidget {
  const MatchHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CurrentUserBloc, CurrentUserState>(
      builder: (context, currentUserState) {
        return Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Compatibility",
                    style: AppTextStyles.headingSemiBold.copyWith(
                      fontSize: 32,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Check your synergy with others",
                    style: AppTextStyles.subHeadingMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: () {
                context.push('/profile');
              },
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.card,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.12),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: _buildUserImage(currentUserState),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildUserImage(CurrentUserState currentUserState) {
    return Container(
      height: 28,
      width: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.secondaryBackground,
        image: currentUserState.userEntity?.userImage != null
            ? DecorationImage(
                image: NetworkImage(currentUserState.userEntity!.userImage),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: currentUserState.userEntity?.userImage == null
          ? Icon(
              PhosphorIcons.user(PhosphorIconsStyle.regular),
              size: 14,
              color: AppColors.textSecondary,
            )
          : null,
    );
  }
}
