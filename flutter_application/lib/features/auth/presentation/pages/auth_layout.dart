import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/pages/create_account.dart';
import 'package:flutter_application/features/auth/presentation/pages/sign_in.dart';
import 'package:flutter_application/features/auth/presentation/widgets/social_button.dart';
import 'package:flutter_application/features/auth/presentation/widgets/tab_item.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/primary_button.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/auth/auth_state.dart';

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
                child: SingleChildScrollView(child: _buildBody(context)),
              ),
              if (isLoading)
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
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () {
              context.pop();
            },
            child: Icon(
              PhosphorIcons.caretLeft(PhosphorIconsStyle.bold),
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text.rich(
          TextSpan(
            text: 'Protected by reCAPTCHA and subject to the Solaro ',
            style: AppTextStyles.captionRegular(context),
            children: [
              TextSpan(
                text: 'Privacy Policy',
                style: AppTextStyles.captionSemiBold(context),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        Container(
          alignment: Alignment.center,
          height: 72,
          width: 72,
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: Theme.of(context).brightness == Brightness.light
                ? [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.12),
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                  ]
                : [],
          ),
        ),
        const SizedBox(height: 32),
        _buildHeading(),
        const SizedBox(height: 32),
        _buildTabBar(),
        const SizedBox(height: 24),
        _buildTabBody(),
        const SizedBox(height: 24),
        PrimaryButton(
          label: selectedIndex == 0 ? 'Sign In' : 'Create Account',
          onTap: () {
            context.go('/home');
          },
        ),
        const SizedBox(height: 24),
        _buildContinueDivider(),
        const SizedBox(height: 24),
        SocialButton(
          icon: Assets.icons.apple,
          label: 'Sign in using Apple',
          onTap: () {
            context.go('/home');
          },
        ),
        const SizedBox(height: 12),
        SocialButton(
          icon: Assets.icons.google,
          label: 'Sign in using Google',
          onTap: () {
            selectedIndex == 0
                ? context.read<AuthBloc>().add(LoginEvent())
                : context.read<AuthBloc>().add(RegisterEvent());
          },
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildHeading() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -0.1),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: Column(
        key: ValueKey<int>(selectedIndex),
        children: [
          Text(
            selectedIndex == 0 ? 'Welcome back' : 'Create Account',
            style: AppTextStyles.headingSemiBold(
              context,
            ).copyWith(fontSize: 32),
          ),
          const SizedBox(height: 8),
          Text(
            selectedIndex == 0
                ? 'Enter your details to sign in.'
                : 'Enter your details to create an account.',
            style: AppTextStyles.bodySemiBold(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          TabItem(
            label: 'Sign In',
            isActive: selectedIndex == 0,
            onTap: () => _changeTab(0),
          ),
          const SizedBox(width: 16),
          TabItem(
            label: 'Create Account',
            isActive: selectedIndex == 1,
            onTap: () => _changeTab(1),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBody() {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: Alignment.topCenter,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: selectedIndex == 0
              ? SignIn(key: _signInKey)
              : CreateAccount(key: _createAccountKey),
        ),
      ),
    );
  }

  Widget _buildContinueDivider() {
    return Row(
      children: [
        Expanded(
          child: Divider(color: Theme.of(context).dividerColor, thickness: 1),
        ),
        const SizedBox(width: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'Or continue with',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Divider(color: Theme.of(context).dividerColor, thickness: 1),
        ),
      ],
    );
  }
}
