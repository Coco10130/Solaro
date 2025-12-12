import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class GenderPage extends StatelessWidget {
  const GenderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body());
  }

  Widget body() {
    return Column(
      children: [
        Text(
          "Gender is important for personalizing your relationship guide and well-being readings",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}