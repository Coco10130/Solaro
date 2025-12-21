import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/progress_bar.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_balance_entity.dart';

class ElementalBalanceCard extends StatelessWidget {
  final ElementalBalanceEntity elementalBalanceData;
  const ElementalBalanceCard({super.key, required this.elementalBalanceData});

  @override
  Widget build(BuildContext context) {
    final double progress = (elementalBalanceData.percent / 100);
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                elementalBalanceData.element,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '${elementalBalanceData.percent}%',
              style: TextStyle(
                color: AppColors.textMuted,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ProgressBar(
          height: 12,
          progress: progress,
          color: elementalBalanceData.color,
        ),
      ],
    );
  }
}
