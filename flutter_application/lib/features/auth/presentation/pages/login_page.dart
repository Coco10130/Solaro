import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/app_background.dart';
import 'package:flutter_application/core/ui/back_button.dart';
import 'package:flutter_application/core/ui/custom_loading_indicator.dart';
import 'package:flutter_application/core/ui/secondary_button.dart';
import 'package:flutter_application/core/ui/snackbar.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.success) {
            context.go('/home');
          } else if (state.status == AuthStatus.error) {
            log('Login page error: ${state.errorMessage}');
            snackBar(
              context,
              state.errorMessage ?? 'Error',
              type: SnackbarType.error,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == AuthStatus.loading;
          return Scaffold(
            body: Stack(
              children: [
                AppBackground(
                  type: AppBackgroundType.personalization,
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
    return Stack(
      children: [
        Positioned(
          top: 40,
          right: 40,
          child: Image.asset(
            'assets/images/star_1.png',
            color: Colors.grey.shade300,
          ),
        ),
        Positioned(
          right: 0,
          left: 0,
          top: 80,
          child: Image.asset('assets/images/pisces.png'),
        ),
        AbsorbPointer(absorbing: isLoading, child: content(context)),
      ],
    );
  }

  Widget content(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: BackButtonWidget(
            onPressed: () {
              context.pop();
            },
          ),
        ),
        Spacer(),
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
          icon: 'assets/icons/google.png',
          type: SecondaryButtonType.google,
          onPressed: () {
            // context.go('/home');
            context.read<AuthBloc>().add(AuthGoogleLoginEvent());
          },
        ),
        SizedBox(height: 14),
        SecondaryButton(
          text: 'Continue with Apple',
          icon: 'assets/icons/apple.png',
          type: SecondaryButtonType.apple,
          onPressed: () {
            context.go('/home');
          },
        ),
        SizedBox(height: 32),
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
}
