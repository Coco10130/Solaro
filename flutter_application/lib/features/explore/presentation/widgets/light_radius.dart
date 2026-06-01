import 'package:flutter/material.dart';

class LightRadius extends StatelessWidget {
  final double? top;
  final double? right;
  final double? left;
  final double? bottom;
  final double? size;

  const LightRadius({
    super.key,
    this.top,
    this.right,
    this.left,
    this.bottom,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      right: right,
      bottom: bottom,
      left: left,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.3),
              blurRadius: 100,
              spreadRadius: 40,
            ),
          ],
        ),
      ),
    );
  }
}
