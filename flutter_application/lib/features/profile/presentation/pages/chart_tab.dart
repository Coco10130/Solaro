import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/presentation/ui/scroll_animated_item.dart';
import '../../../report/presentation/bloc/ascendant/ascendant_bloc.dart';
import '../../domain/entity/natal_chart_response_entity.dart';
import '../bloc/elemental_balance/elemental_balance_bloc.dart';
import '../bloc/elemental_balance/elemental_balance_event.dart';
import '../bloc/house_placement/house_placement_bloc.dart';
import '../bloc/house_placement/house_placement_event.dart';
import '../bloc/natal_chart/natal_chart_bloc.dart';
import '../bloc/natal_chart/natal_chart_event.dart';
import '../widgets/big_three_card.dart';
import '../widgets/elemental_balance.dart';
import '../widgets/house_placement.dart';
import '../widgets/space_chart.dart';
import '../../../report/presentation/bloc/natal_chart/natal_chart_bloc.dart'
    as report_natal_chart;

class ChartTab extends StatelessWidget {
  const ChartTab({super.key});

  static const _sliversSpacing = SliverToBoxAdapter(
    child: SizedBox(height: 24),
  );

  @override
  Widget build(BuildContext context) {
    final natalChartState = context.watch<NatalChartBloc>().state;
    final housePlacementState = context.watch<HousePlacementBloc>().state;
    final chartPlanetState = context
        .watch<report_natal_chart.NatalChartBloc>()
        .state;
    final ascendantState = context.watch<AscendantBloc>().state;
    final elementalBalanceState = context.watch<ElementalBalanceBloc>().state;

    final bigThree = natalChartState.natalChartResponseEntity?.bigThree;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<ElementalBalanceBloc>().add(GetElementalBalanceEvent());
          context.read<HousePlacementBloc>().add(GetHousePlacementEvent());
          context.read<NatalChartBloc>().add(GetNatalChartResponseEvent());
        },
        child: CustomScrollView(
          slivers: [
            // _sliversSpacing,
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'chart_tab_space_chart',
                animationType: ScrollAnimationType.fadeInUp,
                child: SpaceChart(
                  state: natalChartState,
                  ascendantState: ascendantState,
                  chartPlanetState: chartPlanetState,
                ),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'chart_tab_big_three',
                animationType: ScrollAnimationType.zoomIn,
                child: _buildBigThreeCard(bigThree),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'chart_tab_house_placement',
                child: HousePlacement(state: housePlacementState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'chart_tab_elemental_balance',
                child: ElementalBalance(state: elementalBalanceState),
              ),
            ),
            _sliversSpacing,
          ],
        ),
      ),
    );
  }

  Widget _buildBigThreeCard(BigThreeEntity? bigThree) {
    return Row(
      children: [
        Expanded(
          child: BigThreeCard(planet: "sun", sign: bigThree?.sun ?? ""),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: BigThreeCard(planet: "moon", sign: bigThree?.moon ?? ""),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: BigThreeCard(planet: "rising", sign: bigThree?.rising ?? ""),
        ),
      ],
    );
  }
}
