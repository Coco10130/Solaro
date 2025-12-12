import 'package:flutter/material.dart';

class SecondaryButtonBackground extends StatelessWidget {
  final Widget child;
  final double leftPad;
  final double rightPad;
  final double topPad;
  final double bottomPad;
  final VoidCallback? onPressed;

  const SecondaryButtonBackground({
    super.key,
    required this.child,
    required this.leftPad,
    required this.rightPad,
    required this.topPad,
    required this.bottomPad,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(500),
        gradient: LinearGradient(
          colors: [Color(0x40E7E5FC), Colors.black.withValues(alpha: 0.1)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(500),
          boxShadow: [
            BoxShadow(
              color: Color(0x1EB1B4FF),
              blurRadius: 3,
              offset: Offset(0, 4),
              spreadRadius: -5,
            ),
          ],
        ),
        child: Container(
          margin: EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(500),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(500),
              splashColor: Colors.white.withValues(alpha: 0.1),
              highlightColor: Colors.white.withValues(alpha: 0.05),
              child: Padding(
                padding: EdgeInsets.only(
                  left: leftPad,
                  right: rightPad,
                  top: topPad,
                  bottom: bottomPad,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
