import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/shared/widget/secondary_button.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body());
  }

  Widget body() {
    return Column(
      children: [
        Text(
          "Create an account to save your progress",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SecondaryButton(
                text: 'Continue with Google',
                icon: 'assets/icons/google.png',
                type: SecondaryButtonType.google,
                onPressed: () {},
              ),
              SizedBox(height: 14),
              SecondaryButton(
                text: 'Continue with Apple',
                icon: 'assets/icons/apple.png',
                type: SecondaryButtonType.apple,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
