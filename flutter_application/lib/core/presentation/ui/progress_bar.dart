import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';

class ProgressBar extends StatelessWidget {
  final double progress;
  final Gradient? gradient;
  final double? width;
  final double? height;
  final Color? color;
  final Color? backgroundColor;
  const ProgressBar({
    super.key,
    required this.progress,
    this.gradient,
    this.width,
    this.color,
    this.height,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      tween: Tween<double>(begin: 0.0, end: progress),
      builder: (context, value, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final containerWidth = width ?? constraints.maxWidth;
            return Container(
              width: containerWidth,
              height: height ?? 6,
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColors.surface,
                borderRadius: BorderRadius.circular(60),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: containerWidth * value.clamp(0.0, 1.0),
                  height: height ?? 6,
                  decoration: BoxDecoration(
                    color: color,
                    gradient: color == null
                        ? (gradient ?? AppGradients.primary)
                        : null,
                    borderRadius: BorderRadius.circular(60),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
