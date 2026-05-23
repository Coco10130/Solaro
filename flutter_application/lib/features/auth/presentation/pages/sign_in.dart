import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/auth/presentation/widgets/custom_input_field.dart';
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
        CustomInputField(hintText: "Email Address"),
        const SizedBox(height: 16),
        CustomInputField(hintText: "Password", isPassword: true),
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
