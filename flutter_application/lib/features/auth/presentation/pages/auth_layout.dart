import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/auth/auth_state.dart';
import '../bloc/register_user/register_user_bloc.dart';
import '../bloc/register_user/register_user_state.dart';
import '../widgets/auth_layout_body.dart';

class AuthLayout extends StatefulWidget {
  const AuthLayout({super.key});

  @override
  State<AuthLayout> createState() => _AuthLayoutState();
}

class _AuthLayoutState extends State<AuthLayout>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  final GlobalKey _signInKey = GlobalKey();
  final GlobalKey _createAccountKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0.1, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _changeTab(int index) {
    if (selectedIndex != index) {
      _animationController.reset();
      setState(() => selectedIndex = index);
      _animationController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<RegisterUserBloc>()),
        BlocProvider(create: (context) => getIt<AuthBloc>()),
      ],
      child: BlocConsumer<RegisterUserBloc, RegisterUserState>(
        listener: _registerUserListener,
        builder: (context, registerUserState) {
          return BlocConsumer<AuthBloc, AuthState>(
            listener: _authListener,
            builder: (context, authState) {
              return _buildScaffold(
                context,
                authState.status == AuthStateStatus.loading,
                registerUserState.status == RegisterUserStateStatus.loading,
              );
            },
          );
        },
      ),
    );
  }

  void _authListener(BuildContext context, AuthState state) {
    switch (state.status) {
      case AuthStateStatus.authenticated:
        context.go('/home'); // SplashPage already determined they have a token,
        break; // let home handle fetching user data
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

  void _registerUserListener(BuildContext context, RegisterUserState state) {
    switch (state.status) {
      case RegisterUserStateStatus.success:
        snackBar(
          context,
          "Successfully registered",
          type: SnackbarType.success,
        );
        _changeTab(0);
        break;
      case RegisterUserStateStatus.failure:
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

  Widget _buildScaffold(
    BuildContext context,
    bool isLoadingGoogle,
    bool registerLoading,
  ) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  child: AuthLayoutBody(
                    selectedIndex: selectedIndex,
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    signInKey: _signInKey,
                    createAccountKey: _createAccountKey,
                    changeTab: _changeTab,
                  ),
                ),
              ),
            ),
          ),
          if (isLoadingGoogle || registerLoading)
            Positioned(
              top: 0,
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                alignment: Alignment.center,
                color: Colors.black.withValues(alpha: 0.5),
                child: const CustomLoadingIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}
