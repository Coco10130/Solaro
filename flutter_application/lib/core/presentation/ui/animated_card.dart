import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';

import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_gradients.dart';

class AnimatedCard extends StatefulWidget {
  final Widget Function(BuildContext context, double value) childBuilder;
  final bool isSelected;
  final double radius;
  final bool useCardBackground;
  final bool useBoxShadow;

  const AnimatedCard({
    super.key,
    required this.childBuilder,
    this.isSelected = false,
    this.radius = 24.0,
    this.useCardBackground = true,
    this.useBoxShadow = true,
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
        Widget cardContent = Container(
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
              widget.useBoxShadow
                  ? BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4 * value),
                      blurRadius: 24 * value,
                      spreadRadius: 2 * value,
                    )
                  : BoxShadow(),
            ],
          ),
          child: widget.childBuilder(context, value),
        );

        // Conditionally wrap with CardBackground
        if (widget.useCardBackground) {
          return CardBackground(radius: widget.radius, child: cardContent);
        } else {
          return cardContent;
        }
      },
    );
  }
}
