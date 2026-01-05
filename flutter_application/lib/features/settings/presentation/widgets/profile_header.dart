import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ProfileHeader extends StatelessWidget {
  final GetCurrentUserDataState state;

  const ProfileHeader({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: CardBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _avatar(),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      state.user?.fullName ?? "Guest",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      state.user?.userEmail ?? "Guest Email",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(500),
                  color: AppColors.surface,
                ),
                child: Center(
                  child: Icon(
                    PhosphorIcons.pen(),
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatar() {
    return Container(
      height: 56,
      width: 56,
      decoration: BoxDecoration(color: AppColors.card, shape: BoxShape.circle),
      child: state.status == GetCurrentUserDataStateStatus.loading
          ? SizedBox(
              height: 48,
              width: 48,
              child: CircularProgressIndicator.adaptive(),
            )
          : ClipOval(
              child:
                  state.user?.userImage != null &&
                      state.user!.userImage!.isNotEmpty
                  ? Image.network(
                      state.user!.userImage!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) {
                        return _defaultAvatar();
                      },
                    )
                  : _defaultAvatar(),
            ),
    );
  }

  Widget _defaultAvatar() {
    return Container(
      color: Colors.grey.shade800,
      child: const Icon(Icons.person, color: Colors.white70, size: 28),
    );
  }
}
