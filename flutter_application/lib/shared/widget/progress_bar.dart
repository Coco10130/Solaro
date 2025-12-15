import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';

class ProgressBar extends StatelessWidget {
  final double progress;
  const ProgressBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      tween: Tween<double>(begin: 0.0, end: progress),
      builder: (context, value, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            return Container(
              width: double.infinity,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(60),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: constraints.maxWidth * value.clamp(0.0, 1.0),
                  height: 6,
                  decoration: BoxDecoration(
                    gradient: AppGradients.primary,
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
