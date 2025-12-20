import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/home/data/model/elemental_balance_data.dart';
import 'package:flutter_application/core/ui/progress_bar.dart';

class ElementalBalanceCard extends StatelessWidget {
  final ElementalBalanceData elementalBalanceData;
  const ElementalBalanceCard({super.key, required this.elementalBalanceData});

  @override
  Widget build(BuildContext context) {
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
              '${(elementalBalanceData.percent * 100).round()}%',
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
          progress: elementalBalanceData.percent,
          color: elementalBalanceData.color,
        ),
      ],
    );
  }
}
