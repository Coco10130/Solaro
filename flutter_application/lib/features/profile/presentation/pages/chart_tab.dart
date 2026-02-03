import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/features/profile/domain/entity/natal_chart_entity.dart';
import 'package:flutter_application/features/profile/presentation/bloc/elemental_balance/elemental_balance_event.dart';
import 'package:flutter_application/features/profile/presentation/widgets/chart_card.dart';
import 'package:flutter_application/features/profile/presentation/widgets/elemental_balance.dart';
import 'package:flutter_application/features/profile/presentation/widgets/house_placement.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../bloc/elemental_balance/elemental_balance_bloc.dart';
import '../bloc/elemental_balance/elemental_balance_state.dart';
import '../bloc/house_placement/house_placement_bloc.dart';
import '../bloc/house_placement/house_placement_state.dart';

class ChartTab extends StatelessWidget {
  const ChartTab({super.key});

  final List<NatalChartEntity> natalCharts = const [
    NatalChartEntity(
      icon: PhosphorIconsFill.sun,
      planet: "Sun",
      value: "Scorpio",
      color: Colors.amber,
    ),
    NatalChartEntity(
      icon: PhosphorIconsFill.moon,
      planet: "Moon",
      value: "Gemini",
      color: Colors.deepPurple,
    ),
    NatalChartEntity(
      icon: PhosphorIconsFill.sparkle,
      planet: "Rising",
      value: "Libra",
      color: Colors.teal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HousePlacementBloc, HousePlacementState>(
      listener: (context, housePlacementState) {
        log('House Placement State: ${housePlacementState.status}');
      },
      builder: (context, housePlacementState) {
        return BlocConsumer<ElementalBalanceBloc, ElementalBalanceState>(
          listener: (context, elementalBalanceState) {},
          builder: (context, elementalBalanceState) {
            return _buildBody(
              context,
              elementalBalanceState,
              housePlacementState,
            );
          },
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    ElementalBalanceState elementalBalanceState,
    HousePlacementState housePlacementState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<ElementalBalanceBloc>().add(GetElementalBalanceEvent());
        },
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(child: _buildSpace()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Row(
                children: [
                  for (int i = 0; i < natalCharts.length; i++) ...[
                    _buildChartCard(natalCharts[i]),
                    if (i != natalCharts.length - 1) const SizedBox(width: 16),
                  ],
                ],
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: HousePlacement(
                housePlacement: housePlacementState.housePlacement,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ElementalBalance(state: elementalBalanceState),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildSpace() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Color(0xFF200E35),
      ),
    );
  }

  Widget _buildChartCard(NatalChartEntity natalCharts) {
    return Expanded(child: ChartCard(natalCharts: natalCharts));
  }
}
