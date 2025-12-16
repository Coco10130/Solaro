import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/shared/widget/custom_input_field.dart';

class UsernamePage extends StatelessWidget {
  const UsernamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body());
  }

  Widget body() {
    return Column(
      children: [
        Text(
          "A username matters because it holds a personal energy signature that reflects your astrological vibe.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        CustomInputField(hintText: 'Username'),
      ],
    );
  }
}
