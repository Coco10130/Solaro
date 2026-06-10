import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/auth/presentation/bloc/login_user/login_user_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/login_user/login_user_event.dart';
import 'package:flutter_application/features/auth/presentation/widgets/custom_input_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        CustomInputField(
          hintText: "Email Address",
          errorText: context.select(
            (LoginUserBloc bloc) => bloc.state.emailError,
          ),
          onChanged: (value) {
            context.read<LoginUserBloc>().add(
              LoginUserEmailChanged(email: value),
            );
          },
        ),
        const SizedBox(height: 16),
        CustomInputField(
          hintText: "Password",
          isPassword: true,
          errorText: context.select(
            (LoginUserBloc bloc) => bloc.state.passwordError,
          ),
          onChanged: (value) {
            context.read<LoginUserBloc>().add(
              LoginUserPasswordChanged(password: value),
            );
          },
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () {
            context.push('/forgot-password');
          },
          child: Text(
            'Forgot Password?',
            style: AppTextStyles.captionSemiBold(
              context,
            ).copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
