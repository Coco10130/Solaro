import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/ink_well.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/core/presentation/ui/snackbar.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LogoutModal extends StatelessWidget {
  const LogoutModal({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStateStatus.error) {
            snackBar(
              context,
              state.errorMessage ?? "Failed to logout",
              type: SnackbarType.error,
            );
          } else if (state.status == AuthStateStatus.unauthenticated) {
            context.go('/welcome');
          }
        },
        builder: (context, state) {
          return _buildSafeArea(context);
        },
      ),
    );
  }

  Widget _buildSafeArea(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Logout',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 24),
        Divider(color: AppColors.surface),
        const SizedBox(height: 24),
        Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 32),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: CustomInkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.surface),
                    ),
                    child: Center(
                      child: Text(
                        'CANCEL',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: PrimaryButton(
                  text: 'CONFIRM',
                  onPressed: () {
                    context.read<AuthBloc>().add(LogoutEvent());
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
