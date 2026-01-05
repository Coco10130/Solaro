import 'package:flutter/material.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/presentation/ui/background.dart';
import '../../../../core/presentation/ui/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/header.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../../../../gen/assets.gen.dart';
import '../bloc/auth/auth_bloc.dart';
import '../bloc/auth/auth_state.dart';
import '../widgets/secondary_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          _authListener(context, state);
        },
        builder: (context, state) {
          final isLoading = state.status == AuthStateStatus.loading;
          return Scaffold(
            body: Stack(
              children: [
                Background(
                  type: BackgroundType.personalization,
                  child: body(context, isLoading),
                ),
                if (isLoading)
                  Positioned(
                    top: 0,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      alignment: Alignment.center,
                      color: AppColors.background.withValues(alpha: 0.5),
                      child: const CustomLoadingIndicator(),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget body(BuildContext context, bool isLoading) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        children: [
          Header(),
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  top: 40,
                  right: 40,
                  child: Image(image: Assets.images.star1.provider()),
                ),
                Positioned(
                  right: 0,
                  left: 0,
                  top: 80,
                  child: Image(image: Assets.images.pisces.provider()),
                ),
              ],
            ),
          ),
          AbsorbPointer(absorbing: isLoading, child: content(context)),
        ],
      ),
    );
  }

  Widget content(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'Explore the Solaro',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        SizedBox(height: 12),
        Text(
          "Solaro helps you explore cosmic wisdom, uncover hidden patterns, and find clarity in life's path.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        SizedBox(height: 32),
        SecondaryButton(
          text: 'Continue with Google',
          icon: Assets.icons.google,
          type: SecondaryButtonType.google,
          onPressed: () {
            // context.go('/home');
            context.read<AuthBloc>().add(RegisterEvent());
          },
        ),
        SizedBox(height: 14),
        SecondaryButton(
          text: 'Continue with Apple',
          icon: Assets.icons.apple,
          type: SecondaryButtonType.apple,
          onPressed: () {
            context.go('/home');
          },
        ),
        SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Privacy Policy',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
            SizedBox(width: 4),
            Text('•', style: TextStyle(color: AppColors.textMuted)),
            SizedBox(width: 4),
            Text(
              'Terms of Service',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }

  void _authListener(BuildContext context, AuthState state) {
    switch (state.status) {
      case AuthStateStatus.authenticated:
        context.go('/home');
        break;
      case AuthStateStatus.error:
        snackBar(
          context,
          state.errorMessage ?? 'Error',
          type: SnackbarType.error,
        );
        break;
      default:
        break;
    }
  }
}
