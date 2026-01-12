import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class ImageFallback extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const ImageFallback({
    super.key,
    required this.icon,
    this.color = AppColors.error,
    this.size = 32,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(icon, color: color, size: size),
    );
  }
}
