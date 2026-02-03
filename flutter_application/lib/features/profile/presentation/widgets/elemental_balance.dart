import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/profile/domain/entity/elemental_balance_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ElementalBalance extends StatelessWidget {
  const ElementalBalance({super.key});

  final List<ElementalBalanceEntity> elementalBalances = const [
    ElementalBalanceEntity(
      element: "Fire",
      icon: PhosphorIconsFill.fire,
      percentage: "40%",
      color: Colors.red,
    ),
    ElementalBalanceEntity(
      element: "Water",
      icon: PhosphorIconsFill.drop,
      percentage: "30%",
      color: Colors.blue,
    ),
    ElementalBalanceEntity(
      element: "Wind",
      icon: PhosphorIconsFill.wind,
      percentage: "20%",
      color: Colors.grey,
    ),
    ElementalBalanceEntity(
      element: "Earth",
      icon: PhosphorIconsFill.mountains,
      percentage: "10%",
      color: Colors.green,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTitle(),
        const SizedBox(height: 16),
        ...List.generate(
          elementalBalances.length * 2 - 1,
          (index) => index.isEven
              ? _buildContents(context, elementalBalances[index ~/ 2])
              : const SizedBox(height: 16),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Text("Elemental Balance", style: AppTextStyles.headingMedium),
          const Spacer(),
          Icon(
            PhosphorIconsRegular.chartBar,
            color: AppColors.textSecondary,
            size: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildContents(BuildContext context, ElementalBalanceEntity balance) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: balance.color.shade400,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Icon(balance.icon, color: Colors.white, size: 16),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(balance.element, style: AppTextStyles.bodySemiBold),
              ),
              const SizedBox(width: 16),
              Text(
                balance.percentage,
                style: AppTextStyles.captionBold.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(500),
            child: Container(
              width: double.infinity,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.secondaryBackground,
                borderRadius: BorderRadius.circular(500),
              ),
              alignment: Alignment.centerLeft,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double percentage =
                      double.parse(balance.percentage.replaceAll('%', '')) /
                      100;

                  return Container(
                    width: constraints.maxWidth * percentage,
                    height: 6,
                    decoration: BoxDecoration(
                      color: balance.color.shade400,
                      borderRadius: BorderRadius.circular(500),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
