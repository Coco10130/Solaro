import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/auth/auth_state.dart';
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
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, authState) {
          _authListener(context, authState);
        },
        builder: (context, authState) {
          final isLoading = authState.status == AuthStateStatus.loading;
          return _buildScaffold(context, isLoading);
        },
      ),
    );
  }

  void _authListener(BuildContext context, AuthState state) {
    switch (state.status) {
      case AuthStateStatus.authenticated:
        context.go(selectedIndex == 0 ? '/home' : '/personalization');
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

  Widget _buildScaffold(BuildContext context, bool isLoading) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              Padding(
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
              if (isLoading)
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
        ),
      ),
    );
  }
}
