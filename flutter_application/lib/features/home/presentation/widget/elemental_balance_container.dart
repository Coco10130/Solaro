import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/custom_border_radius.dart';
import 'package:flutter_application/features/home/data/model/elemental_balance_data.dart';
import 'package:flutter_application/features/home/presentation/widget/elemental_balance_card.dart';

class ElementalBalanceContainer extends StatelessWidget {
  const ElementalBalanceContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBorderRadius(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ...elementalBalanceList.map((elementalBalance) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ElementalBalanceCard(
                  elementalBalanceData: elementalBalance,
                ),
              );
            }),
            Container(
              width: double.infinity,
              height: 1,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Your chart shows strong Fire energy, balanced with Water influences. This creates a dynamic, emotionally intelligent personality.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
