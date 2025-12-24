import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/core/ui/primary_button.dart';
import 'package:flutter_application/core/ui/snackbar.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme/app_colors.dart';
import '../../../core/ui/custom_loading_indicator.dart';
import '../../auth/presentation/bloc/auth_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.error) {
            snackBar(
              context,
              state.errorMessage ?? "Failed to logout",
              type: SnackbarType.error,
            );
          } else if (state.status == AuthStatus.success) {
            context.go('/welcome');
          }
        },
        builder: (context, state) {
          return Background(
            type: BackgroundType.main,
            child: Stack(
              children: [
                Center(
                  child: PrimaryButton(
                    text: "LOGOUT",
                    onPressed: () {
                      context.read<AuthBloc>().add(AuthLogoutUserEvent());
                    },
                  ),
                ),
                if (state.status == AuthStatus.loading)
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
}
