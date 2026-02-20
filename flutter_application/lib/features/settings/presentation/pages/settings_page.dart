import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/back_header.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/current_user/current_user_event.dart';
import 'package:flutter_application/features/settings/presentation/widgets/account_section.dart';
import 'package:flutter_application/features/settings/presentation/widgets/feedback_section.dart';
import 'package:flutter_application/features/settings/presentation/widgets/logout_modal.dart';
import 'package:flutter_application/features/settings/presentation/widgets/support_section.dart';
import 'package:flutter_application/features/settings/presentation/widgets/user_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/ui/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../../../auth/presentation/bloc/auth/auth_state.dart';
import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_state.dart';
import '../widgets/services_section.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<AuthBloc>()),
        BlocProvider(
          create: (context) =>
              getIt<CurrentUserBloc>()..add(GetCurrentUserEvent()),
        ),
      ],
      child: BlocBuilder<CurrentUserBloc, CurrentUserState>(
        builder: (context, currentUserState) {
          return BlocConsumer<AuthBloc, AuthState>(
            listener: (context, authState) {
              _authListener(context, authState);
            },
            builder: (context, authState) {
              return _buildScaffold(context, authState, currentUserState);
            },
          );
        },
      ),
    );
  }

  Widget _builder(
    BuildContext context,
    CurrentUserState currentUserState,
    AuthState authState,
  ) {
    switch (currentUserState.status) {
      case CurrentUserStateStatus.initial:
      case CurrentUserStateStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case CurrentUserStateStatus.success:
        final isLoggingOut = authState.status == AuthStateStatus.loading;
        return Stack(
          children: [
            _buildSuccessBody(context, currentUserState, authState),
            if (isLoggingOut)
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  alignment: Alignment.center,
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.5),
                  child: const CustomLoadingIndicator(),
                ),
              ),
          ],
        );
      case CurrentUserStateStatus.failure:
        return const Center(child: Text('Failed to load user data'));
    }
  }

  Widget _buildScaffold(
    BuildContext context,
    AuthState authState,
    CurrentUserState currentUserState,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: _builder(context, currentUserState, authState)),
    );
  }

  Widget _buildSuccessBody(
    BuildContext context,
    CurrentUserState currentUserState,
    AuthState authState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(child: BackHeader(title: 'Settings')),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: UserCard(currentUserState: currentUserState),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(child: ServicesSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(child: FeedbackSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(child: SupportSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (modalContext) {
                    return BlocProvider.value(
                      value: context.read<AuthBloc>(),
                      child: LogoutModal(),
                    );
                  },
                );
              },
              child: AccountSection(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  void _authListener(BuildContext context, AuthState authState) {
    if (authState.status == AuthStateStatus.error) {
      snackBar(
        context,
        authState.errorMessage ?? "Failed to logout",
        type: SnackbarType.error,
      );
    } else if (authState.status == AuthStateStatus.unauthenticated) {
      snackBar(context, "Logged out successfully", type: SnackbarType.success);
      context.go('/auth-layout');
    }
  }
}
