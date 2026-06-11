import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/presentation/bloc/auth_redirect/auth_redirect_bloc.dart';
import '../../../features/auth/presentation/bloc/auth_redirect/auth_redirect_event.dart';
import '../../../features/auth/presentation/bloc/auth_redirect/auth_redirect_state.dart';
import '../ui/loading/custom_loading_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<AuthRedirectBloc>()..add(CheckAuthRedirectEvent()),
      child: BlocListener<AuthRedirectBloc, AuthRedirectState>(
        listener: (context, state) {
          switch (state.status) {
            case AuthRedirectStateStatus.toHome:
              context.go('/home');
              break;
            case AuthRedirectStateStatus.toPersonalization:
              context.go('/personalization');
              break;
            case AuthRedirectStateStatus.toOnboarding:
              context.go('/onboarding');
              break;
            default:
              break;
          }
        },
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: CustomLoadingPage(
              label: 'Gazing at the stars',
              subLabel: 'Charting your cosmic path',
            ),
          ),
        ),
      ),
    );
  }
}
