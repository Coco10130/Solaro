import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class InterestPage extends StatelessWidget {
  const InterestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body());
  }

  Widget body() {
    return Column(
      children: [
        Text(
          "What interest you most in life?",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
