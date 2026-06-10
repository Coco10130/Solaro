import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/login_user/login_user_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/send_otp/send_otp_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/send_otp/send_otp_state.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/loading/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/auth/auth_state.dart';
import '../bloc/login_user/login_user_state.dart';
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
        BlocProvider(create: (context) => getIt<LoginUserBloc>()),
        BlocProvider(create: (context) => getIt<AuthBloc>()),
        BlocProvider(create: (context) => getIt<SendOtpBloc>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AuthBloc, AuthState>(listener: _authListener),
          BlocListener<RegisterUserBloc, RegisterUserState>(
            listener: _registerUserListener,
          ),
          BlocListener<LoginUserBloc, LoginUserState>(
            listener: _loginUserListener,
          ),
          BlocListener<SendOtpBloc, SendOtpState>(listener: _sendOtpListener),
        ],
        child: Builder(
          builder: (context) {
            return _buildScaffold(context);
          },
        ),
      ),
    );
  }

  void _authListener(BuildContext context, AuthState state) {
    switch (state.status) {
      case AuthStateStatus.authenticated:
        state.hasUserDetails
            ? context.go('/home')
            : context.go('/personalization');
        break;
      case AuthStateStatus.error:
        snackBar(
          context,
          state.errorMessage ?? 'Error',
          type: SnackbarType.error,
        );
        log('AUTH ERROR: ${state.errorMessage}');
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

  void _loginUserListener(BuildContext context, LoginUserState state) {
    switch (state.status) {
      case LoginUserStateStatus.success:
        state.hasUserDetails
            ? context.go('/home')
            : context.go('/personalization');
        break;
      case LoginUserStateStatus.failure:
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

  void _sendOtpListener(BuildContext context, SendOtpState state) {
    switch (state.status) {
      case SendOtpStateStatus.success:
        context.push(
          '/email-otp',
          extra: {
            "hash": state.hash,
            "email": state.email,
            'registerUserBloc': context.read<RegisterUserBloc>(),
          },
        );
        break;
      case SendOtpStateStatus.failure:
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

  Widget _buildScaffold(BuildContext context) {
    final isLoading =
        context.select(
          (AuthBloc b) => b.state.status == AuthStateStatus.loading,
        ) ||
        context.select(
          (RegisterUserBloc b) =>
              b.state.status == RegisterUserStateStatus.loading,
        ) ||
        context.select(
          (LoginUserBloc b) => b.state.status == LoginUserStateStatus.loading,
        ) ||
        context.select(
          (SendOtpBloc b) => b.state.status == SendOtpStateStatus.loading,
        );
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
    );
  }
}
