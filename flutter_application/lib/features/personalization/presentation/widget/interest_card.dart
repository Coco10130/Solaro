import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/animated_card.dart';

import '../../../../config/theme/app_colors.dart';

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
      child: AnimatedCard(
        isSelected: isSelected,
        childBuilder: (context, value) {
          return Center(
            child: Text(
              interest,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : null,
              ),
            ),
          );
        },
      ),
    );
  }
}
