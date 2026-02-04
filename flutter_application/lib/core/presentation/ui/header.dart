import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../features/auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../features/auth/presentation/bloc/current_user/current_user_state.dart';

class Header extends StatelessWidget {
  final String title;

  const Header({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final report = location == '/report';
    final explore = location == '/explore';

    return BlocBuilder<CurrentUserBloc, CurrentUserState>(
      builder: (context, currentUserState) {
        return Row(
          children: [
            report || explore
                ? SizedBox.shrink()
                : Expanded(
                    child: FadeInLeft(
                      delay: const Duration(milliseconds: 50),
                      child: Text(
                        'SOLARO',
                        style: AppTextStyles.captionBold.copyWith(
                          color: AppColors.textSecondary,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),
            Expanded(
              flex: 2,
              child: FadeInDown(
                delay: const Duration(milliseconds: 50),
                child: Text(
                  title,
                  textAlign: report || explore
                      ? TextAlign.start
                      : TextAlign.center,
                  maxLines: 1,
                  style: AppTextStyles.headingSemiBold.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),
            Expanded(
              child: FadeInRight(
                delay: const Duration(milliseconds: 50),
                child: _buildLeftSide(
                  context,
                  currentUserState,
                  report,
                  explore,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLeftSide(
    BuildContext context,
    CurrentUserState currentUserState,
    bool report,
    bool explore,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        report
            ? _buildContainer(
                PhosphorIcons.shareNetwork(PhosphorIconsStyle.regular),
              )
            : SizedBox.shrink(),

        explore
            ? _buildContainer(
                PhosphorIcons.bagSimple(PhosphorIconsStyle.regular),
              )
            : SizedBox.shrink(),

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

  Widget _buildContainer(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.secondaryBackground,
      ),
      child: Icon(icon, size: 16),
    );
  }
}
