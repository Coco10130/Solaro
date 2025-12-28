import 'dart:developer';

import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/router/router_imports.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/bloc/auth/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth/auth_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStateStatus.unauthenticated) {
            context.go('/login');
          } else if (state.status == AuthStateStatus.error) {
            log('Error logout: ${state.errorMessage}');
          }
        },
        builder: (context, state) {
          return Background(
            type: BackgroundType.main,
            child: Center(
              child: PrimaryButton(
                text: "Logout",
                onPressed: () {
                  context.read<AuthBloc>().add(LogoutEvent());
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
