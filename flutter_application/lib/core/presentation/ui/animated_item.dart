import 'package:flutter/material.dart';

class AnimatedItem extends StatelessWidget {
  final AnimationController animation;
  final int delay;
  final Widget child;

  const AnimatedItem({
    super.key,
    required this.animation,
    required this.delay,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final delayedAnimation = CurvedAnimation(
      parent: animation,
      curve: Interval(
        delay / 1000,
        (delay + 300) / 1000,
        curve: Curves.easeOut,
      ),
    );

    return FadeTransition(
      opacity: delayedAnimation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.1),
          end: Offset.zero,
        ).animate(delayedAnimation),
        child: child,
      ),
    );
  }
}
