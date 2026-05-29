import 'package:flutter/material.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/login_user/login_user_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/login_user/login_user_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/send_otp/send_otp_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/send_otp/send_otp_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/primary_button.dart';
import '../../../../gen/assets.gen.dart';
import '../bloc/auth/auth_event.dart';
import '../bloc/register_user/register_user_bloc.dart';
import '../pages/create_account.dart';
import '../pages/sign_in.dart';
import 'social_button.dart';
import 'tab_item.dart';

class AuthLayoutBody extends StatelessWidget {
  final int selectedIndex;
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final GlobalKey signInKey;
  final GlobalKey createAccountKey;
  final Function(int) changeTab;

  const AuthLayoutBody({
    super.key,
    required this.selectedIndex,
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.signInKey,
    required this.createAccountKey,
    required this.changeTab,
  });

  @override
  Widget build(BuildContext context) {
    final email = context.watch<RegisterUserBloc>().state.email;
    return Column(
      children: [
        const SizedBox(height: 24),
        const SizedBox(height: 48),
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
        _buildHeading(context),
        const SizedBox(height: 32),
        _buildTabBar(context),
        const SizedBox(height: 24),
        _buildTabBody(),
        const SizedBox(height: 24),
        PrimaryButton(
          label: selectedIndex == 0 ? 'Sign In' : 'Create Account',
          isDisabled: selectedIndex == 0
              ? context.select((LoginUserBloc b) => b.state.isSubmitDisabled)
              : context.select(
                  (RegisterUserBloc b) => b.state.isSubmitDisabled,
                ),
          onTap: () {
            selectedIndex == 0
                ? context.read<LoginUserBloc>().add(LoginUser())
                // : context.read<RegisterUserBloc>().add(RegisterUser());
                : context.read<SendOtpBloc>().add(SendOtp(email: email));
          },
        ),
        const SizedBox(height: 24),
        _buildContinueDivider(context),
        const SizedBox(height: 24),
        SocialButton(
          icon: Assets.icons.apple,
          label: 'Sign in using Apple',
          onTap: () {
            selectedIndex == 0
                ? null
                : context.read<AuthBloc>().add(AppleRegisterEvent());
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

  Widget _buildHeading(BuildContext context) {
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

  Widget _buildTabBar(BuildContext context) {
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
            onTap: () => changeTab(0),
          ),
          const SizedBox(width: 16),
          TabItem(
            label: 'Create Account',
            isActive: selectedIndex == 1,
            onTap: () => changeTab(1),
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
        opacity: fadeAnimation,
        child: SlideTransition(
          position: slideAnimation,
          child: selectedIndex == 0
              ? SignIn(key: signInKey)
              : CreateAccount(key: createAccountKey),
        ),
      ),
    );
  }

  Widget _buildContinueDivider(BuildContext context) {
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
