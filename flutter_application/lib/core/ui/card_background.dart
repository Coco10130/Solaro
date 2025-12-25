import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';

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
      padding: stroke ? const EdgeInsets.all(1) : null,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: stroke ? AppGradients.border : null,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: child,
      ),
    );
  }
}
