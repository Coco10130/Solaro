import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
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
              child: FadeInLeft(
                delay: const Duration(milliseconds: 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Compatibility",
                      style: AppTextStyles.headingSemiBold(
                        context,
                      ).copyWith(fontSize: 32, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Check your synergy with others",
                      style: AppTextStyles.subHeadingMedium(context).copyWith(
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            FadeInRight(
              delay: const Duration(milliseconds: 100),
              child: GestureDetector(
                onTap: () {
                  context.push('/profile');
                },
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).cardColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withValues(alpha: 0.12),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: _buildUserImage(context, currentUserState),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildUserImage(
    BuildContext context,
    CurrentUserState currentUserState,
  ) {
    return Container(
      height: 28,
      width: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.surface,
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
              color: Theme.of(context).colorScheme.onSecondary,
            )
          : null,
    );
  }
}
