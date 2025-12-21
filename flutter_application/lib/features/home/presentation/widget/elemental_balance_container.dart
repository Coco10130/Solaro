import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/custom_border_radius.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/widget/elemental_balance_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ElementalBalanceContainer extends StatelessWidget {
  const ElementalBalanceContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (prev, curr) =>
          prev.elementalInsight != curr.elementalInsight ||
          prev.elementalStatus != curr.elementalStatus,
      builder: (context, state) {
        final insight =
            state.elementalInsight ?? ElementalInsightEntity.fallback();
        final elements = insight.elements;

        return CustomBorderRadius(
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ...elements.map((elementalBalance) {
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
                  insight.insight,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
