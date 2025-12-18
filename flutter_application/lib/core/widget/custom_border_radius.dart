import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class CustomBorderRadius extends StatelessWidget {
  final Widget child;
  final double? radius;
  const CustomBorderRadius({super.key, required this.child, this.radius});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius ?? 24),
        gradient: LinearGradient(
          colors: [Color(0x40E7E5FC), Colors.black.withValues(alpha: 0.0)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: AppColors.container,
          borderRadius: BorderRadius.circular(radius ?? 24),
        ),
        child: child,
      ),
    );
  }
}
