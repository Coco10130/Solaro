import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/profile/presentation/bloc/elemental_balance/elemental_balance_state.dart';
import 'package:flutter_application/features/profile/presentation/widgets/chart_section_title.dart';
import 'package:flutter_application/features/profile/presentation/widgets/elemental_balance_card.dart';

import '../../domain/entity/elemental_balance_entity.dart';

class ElementalBalance extends StatelessWidget {
  final ElementalBalanceState state;

  const ElementalBalance({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final elements =
        state.elementalBalance ??
        ElementalBalanceEntity(air: 0, earth: 0, fire: 0, water: 0);

    return Column(
      children: [
        FadeInLeft(
          delay: const Duration(milliseconds: 100),
          child: ChartSectionTitle(title: 'Elemental Balance', showIcon: true),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: const Duration(milliseconds: 200),
          child: ElementalBalanceCard(
            element: "Fire",
            percentages: elements.fire,
          ),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: const Duration(milliseconds: 300),
          child: ElementalBalanceCard(
            element: "Water",
            percentages: elements.water,
          ),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: const Duration(milliseconds: 400),
          child: ElementalBalanceCard(
            element: "Air",
            percentages: elements.air,
          ),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: const Duration(milliseconds: 500),
          child: ElementalBalanceCard(
            element: "Earth",
            percentages: elements.earth,
          ),
        ),
      ],
    );
  }
}
