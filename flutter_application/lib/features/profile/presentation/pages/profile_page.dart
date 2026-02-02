import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/ui/snackbar.dart';
import '../../../auth/presentation/bloc/auth/auth_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          _authListener(context, state);
        },
        builder: (context, state) {
          return _buildScaffold(context);
        },
      ),
    );
  }

  Widget _buildScaffold(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<AuthBloc>().add(LogoutEvent());
              },
              child: const Text('Logout'),
            ),
          ),
        ),
      ),
    );
  }

  void _authListener(BuildContext context, AuthState state) {
    switch (state.status) {
      case AuthStateStatus.unauthenticated:
        context.go('/welcome');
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
