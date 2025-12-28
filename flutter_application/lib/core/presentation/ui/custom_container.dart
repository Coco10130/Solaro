import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class CustomContainer extends StatelessWidget {
  final Widget child;

  const CustomContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColors.card,
      ),
      child: child,
    );
  }
}
