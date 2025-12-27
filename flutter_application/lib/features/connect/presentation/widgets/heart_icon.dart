import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

class HeartIcon extends StatelessWidget {
  final double padding;
  const HeartIcon({super.key, this.padding = 24});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFDB2777)),
        shape: BoxShape.circle,
        color: Color(0xFFDB2777).withValues(alpha: 0.24),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFDB2777).withValues(alpha: 0.24),
            blurRadius: 48,
            spreadRadius: 32,
          ),
        ],
      ),
      child: Icon(Icons.favorite_rounded, color: AppColors.textPrimary),
    );
  }
}
