import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/animated_card.dart';

class SquareSelection extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback? onTap;
  final Duration animationDuration;

  const SquareSelection({
    super.key,
    required this.icon,
    this.isSelected = false,
    this.onTap,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 100,
        width: 100,
        child: AnimatedCard(
          isSelected: isSelected,
          childBuilder: (context, value) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Transform.scale(
                  scale: 1.0 + (0.1 * value),
                  child: Icon(
                    icon,
                    color: Color.lerp(
                      AppColors.textSecondary,
                      AppColors.textPrimary,
                      value,
                    ),
                    size: 48,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
