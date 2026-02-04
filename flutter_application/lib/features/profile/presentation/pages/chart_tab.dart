import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/pages/error_screen.dart';
import 'package:flutter_application/core/presentation/pages/loading_screen.dart';
import 'package:flutter_application/features/profile/presentation/bloc/elemental_balance/elemental_balance_event.dart';
import 'package:flutter_application/features/profile/presentation/widgets/big_three_card.dart';
import 'package:flutter_application/features/profile/presentation/widgets/elemental_balance.dart';
import 'package:flutter_application/features/profile/presentation/widgets/house_placement.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entity/natal_chart_response_entity.dart';
import '../bloc/elemental_balance/elemental_balance_bloc.dart';
import '../bloc/elemental_balance/elemental_balance_state.dart';
import '../bloc/house_placement/house_placement_bloc.dart';
import '../bloc/house_placement/house_placement_event.dart';
import '../bloc/house_placement/house_placement_state.dart';
import '../bloc/natal_chart/natal_chart_bloc.dart';
import '../bloc/natal_chart/natal_chart_event.dart';
import '../bloc/natal_chart/natal_chart_state.dart';

class ChartTab extends StatelessWidget {
  const ChartTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NatalChartBloc, NatalChartState>(
      builder: (context, natalChartState) {
        return BlocBuilder<HousePlacementBloc, HousePlacementState>(
          builder: (context, housePlacementState) {
            return BlocBuilder<ElementalBalanceBloc, ElementalBalanceState>(
              builder: (context, elementalBalanceState) {
                return _buildContent(
                  context,
                  natalChartState,
                  housePlacementState,
                  elementalBalanceState,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    NatalChartState natalChartState,
    HousePlacementState housePlacementState,
    ElementalBalanceState elementalBalanceState,
  ) {
    final isLoading =
        natalChartState.status == NatalChartStateStatus.loading ||
        housePlacementState.status == HousePlacementStateStatus.loading ||
        elementalBalanceState.status == ElementalBalanceStateStatus.loading;

    final isError =
        natalChartState.status == NatalChartStateStatus.error ||
        housePlacementState.status == HousePlacementStateStatus.error ||
        elementalBalanceState.status == ElementalBalanceStateStatus.error;

    final isSuccess =
        natalChartState.status == NatalChartStateStatus.success &&
        housePlacementState.status == HousePlacementStateStatus.success &&
        elementalBalanceState.status == ElementalBalanceStateStatus.success;

    if (isLoading) return const LoadingScreen();

    if (isError) {
      return const ErrorScreen(
        errorMessage:
            "An error occurred while fetching your chart data. Please try again.",
      );
    }

    if (!isSuccess) return const SizedBox.shrink();

    return _buildBody(
      context,
      natalChartState,
      housePlacementState,
      elementalBalanceState,
    );
  }

  Widget _buildBody(
    BuildContext context,
    NatalChartState natalChartState,
    HousePlacementState housePlacementState,
    ElementalBalanceState elementalBalanceState,
  ) {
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
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: _buildSpace(
                  natalChartState.natalChartResponseEntity?.label,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: _buildBigThreeCard(bigThree),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: HousePlacement(
                  housePlacement: housePlacementState.housePlacement,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: ElementalBalance(state: elementalBalanceState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildSpace(LabelEntity? label) {
    return Stack(
      children: [
        Container(
          height: 350,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: const Color(0xFF200E35),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white12,
                border: Border.all(color: Colors.white24),
                borderRadius: BorderRadius.circular(500),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${label?.sunSign} Sun",
                    style: AppTextStyles.captionSemiBold.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "•",
                    style: AppTextStyles.captionSemiBold.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "${label?.dominantElement} Dominant",
                    style: AppTextStyles.captionSemiBold.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBigThreeCard(BigThreeEntity? bigThree) {
    return Row(
      children: [
        Expanded(
          child: ZoomIn(
            delay: const Duration(milliseconds: 100),
            child: BigThreeCard(planet: "sun", sign: bigThree?.sun ?? ""),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ZoomIn(
            delay: const Duration(milliseconds: 200),
            child: BigThreeCard(planet: "moon", sign: bigThree?.moon ?? ""),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ZoomIn(
            delay: const Duration(milliseconds: 300),
            child: BigThreeCard(planet: "rising", sign: bigThree?.rising ?? ""),
          ),
        ),
      ],
    );
  }
}
