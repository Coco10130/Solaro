import 'package:flutter/material.dart';

class CustomGlow extends StatelessWidget {
  final double size;
  final Color color;

  const CustomGlow({
    super.key,
    this.size = 200,
    this.color = const Color(0xFFB388FF),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: 0.09),
            color.withValues(alpha: 0.03),
            Colors.transparent,
          ],
          stops: const [0.2, 0.6, 1],
        ),
      ),
    );
  }
}
