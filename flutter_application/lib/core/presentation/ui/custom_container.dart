import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class CustomContainer extends StatelessWidget {
  final Widget child;
  final Color color;
  final double padding;

  const CustomContainer({
    super.key,
    required this.child,
    this.color = AppColors.card,
    this.padding = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: color,
      ),
      child: child,
    );
  }
}
