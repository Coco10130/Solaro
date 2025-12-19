import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';

class InterestCard extends StatelessWidget {
  final String interest;
  final bool isSelected;
  final VoidCallback? onTap;

  const InterestCard({
    super.key,
    required this.interest,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        curve: Curves.easeInOut,
        tween: Tween<double>(begin: 0, end: isSelected ? 1 : 0),
        duration: const Duration(milliseconds: 300),
        builder: (context, value, child) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Color.lerp(
                  Color(0x4D7F5AD4),
                  Colors.transparent,
                  value,
                )!,
              ),
              gradient: LinearGradient(
                colors: AppGradients.primary.colors
                    .map(
                      (color) => Color.lerp(Color(0xFF090219), color, value)!,
                    )
                    .toList(),
                begin: AppGradients.primary.begin,
                end: AppGradients.primary.end,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF7F5AD4).withValues(alpha: 0.4 * value),
                  blurRadius: 12 * value,
                  spreadRadius: 2 * value,
                ),
              ],
            ),
            child: Center(
              child: Text(
                interest,
                style: TextStyle(color: AppColors.textPrimary),
              ),
            ),
          );
        },
      ),
    );
  }
}
