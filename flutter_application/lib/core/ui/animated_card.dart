import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/card_background.dart';

import '../../config/theme/app_colors.dart';
import '../../config/theme/app_gradients.dart';

class AnimatedCard extends StatefulWidget {
  final Widget Function(BuildContext context, double value) childBuilder;
  final bool isSelected;
  final double radius;
  const AnimatedCard({
    super.key,
    required this.childBuilder,
    this.isSelected = false,
    this.radius = 24.0,
  });

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      curve: Curves.easeInOut,
      tween: Tween<double>(begin: 0, end: widget.isSelected ? 1 : 0),
      duration: const Duration(milliseconds: 300),
      builder: (context, value, child) {
        return CardBackground(
          radius: widget.radius,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.radius),
              gradient: LinearGradient(
                colors: AppGradients.primary.colors
                    .map((color) => Color.lerp(AppColors.card, color, value)!)
                    .toList(),
                begin: AppGradients.primary.begin,
                end: AppGradients.primary.end,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4 * value),
                  blurRadius: 24 * value,
                  spreadRadius: 2 * value,
                ),
              ],
            ),
            child: widget.childBuilder(context, value),
          ),
        );
      },
    );
  }
}
