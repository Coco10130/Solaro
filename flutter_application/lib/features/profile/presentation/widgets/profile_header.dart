import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';

class ProfileHeader extends StatelessWidget {
  final GetCurrentUserDataState state;
  const ProfileHeader({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Header(title: 'Profile', isSettings: true),
          const SizedBox(height: 24),
          _profile(),
          const SizedBox(height: 24),
          Text(
            state.user?.fullName ?? "Guest",
            style: AppTextStyles.bodyLargeSemiBold,
          ),
          const SizedBox(height: 4),
          Text(
            state.user?.userEmail ?? "Guest",
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _profile() {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(color: AppColors.card, shape: BoxShape.circle),
      child: state.status == GetCurrentUserDataStateStatus.loading
          ? CircularProgressIndicator.adaptive()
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
