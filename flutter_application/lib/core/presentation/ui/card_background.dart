import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:gradient_borders/gradient_borders.dart';

class CardBackground extends StatelessWidget {
  final Widget child;
  final double radius;
  final bool stroke;
  const CardBackground({
    super.key,
    required this.child,
    this.radius = 24.0,
    this.stroke = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(radius),
        border: stroke
            ? GradientBoxBorder(gradient: AppColors.borderGradient, width: 0.5)
            : null,
      ),
      child: child,
    );
  }
}
