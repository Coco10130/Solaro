import 'package:flutter_application/config/router/router_imports.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/pages/error_screen.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/pages/loading_screen.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CompleteProfilePage extends StatelessWidget {
  final GetCurrentUserDataState state;
  const CompleteProfilePage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.secondary,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Builder(
          builder: (context) {
            if (state.status == GetCurrentUserDataStateStatus.loading) {
              return LoadingScreen();
            } else if (state.status == GetCurrentUserDataStateStatus.failure) {
              return ErrorScreen(errorMessage: state.errorMessage ?? "Error");
            } else if (state.status == GetCurrentUserDataStateStatus.success) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Welcome back!', style: AppTextStyles.heading3SemiBold),
                  const SizedBox(height: 24),
                  _avatar(),
                  const SizedBox(height: 24),
                  Text(
                    state.user?.fullName ?? 'Guest',
                    style: AppTextStyles.bodyLargeSemiBold,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    state.user?.userEmail ?? 'Email Guest',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  Expanded(child: _container()),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    text: 'Begin Personalization',
                    onPressed: () {
                      context.push('/personalization');
                    },
                  ),
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }

  Widget _avatar() {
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

  Widget _container() {
    final List<Feature> features = [
      Feature(
        id: 1,
        icon: PhosphorIcons.target(PhosphorIconsStyle.fill),
        heading: 'Discover your signs',
        subheading: 'Sun, Moon & Rising signs revealed',
      ),
      Feature(
        id: 2,
        icon: PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
        heading: 'Cosmic Matches',
        subheading: 'Find compatible souls',
      ),
      Feature(
        id: 3,
        icon: PhosphorIcons.moonStars(PhosphorIconsStyle.fill),
        heading: 'Daily Insights',
        subheading: 'Personalized horoscopes',
      ),
    ];
    return CardBackground(
      stroke: false,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
        child: Column(
          children: [
            Icon(
              PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
              color: AppColors.primary,
              size: 32,
            ),
            const SizedBox(height: 24),
            Text(
              'Complete your cosmic profile',
              style: AppTextStyles.bodyLargeSemiBold,
            ),
            const SizedBox(height: 12),
            Text(
              'Share your birth details to unlock personalized astrological insights and find your perfect cosmic matches.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: 24),
            const Spacer(),
            ...features.map((feature) {
              return _featureCard(
                feature.id,
                feature.icon,
                feature.heading,
                feature.subheading,
              );
            }),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _featureCard(
    int id,
    IconData icon,
    String heading,
    String subheading,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: id == 1
                  ? AppColors.socialGradient
                  : id == 2
                  ? AppColors.loveGradient
                  : AppColors.selfGradient,
            ),
            child: Icon(icon, color: AppColors.textPrimary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  heading,
                  style: AppTextStyles.bodyMediumSemiBold.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subheading,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Feature {
  final int id;
  final IconData icon;
  final String heading;
  final String subheading;

  Feature({
    required this.id,
    required this.icon,
    required this.heading,
    required this.subheading,
  });
}
