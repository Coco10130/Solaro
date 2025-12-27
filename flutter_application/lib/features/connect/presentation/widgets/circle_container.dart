import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/ui/card_background.dart';

class CircleContainer extends StatelessWidget {
  final IconData icon;
  const CircleContainer({super.key, this.icon = Icons.person_add});

  @override
  Widget build(BuildContext context) {
    return CardBackground(
      stroke: false,
      radius: 500,
      child: SizedBox(
        height: 120,
        width: 120,
        child: Center(
          child: Icon(icon, color: AppColors.textSecondary, size: 32),
        ),
      ),
    );
  }
}
