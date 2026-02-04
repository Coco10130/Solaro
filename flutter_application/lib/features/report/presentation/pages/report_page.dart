import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/report/presentation/bloc/aspects_points/aspects_points_event.dart';
import 'package:flutter_application/features/report/presentation/widgets/ascendant_and_houses.dart';
import 'package:flutter_application/features/report/presentation/widgets/aspects.dart';
import 'package:flutter_application/features/report/presentation/widgets/calculated_points.dart';
import 'package:flutter_application/features/report/presentation/widgets/introduction.dart';
import 'package:flutter_application/features/report/presentation/widgets/planet_positions.dart';
import 'package:flutter_application/features/report/presentation/widgets/user_data_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/ascendant/ascendant_bloc.dart';
import '../bloc/ascendant/ascendant_state.dart';
import '../bloc/aspects_points/aspects_points_bloc.dart';
import '../bloc/aspects_points/aspects_points_state.dart';
import '../bloc/planet_positions/planet_positions_bloc.dart';
import '../bloc/planet_positions/planet_positions_state.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AspectsPointsBloc, AspectsPointsState>(
      listener: (context, aspectsPointsState) {},
      builder: (context, aspectsPointsState) {
        return BlocConsumer<AscendantBloc, AscendantState>(
          listener: (context, ascendantState) {},
          builder: (context, ascendantState) {
            return BlocConsumer<PlanetPositionsBloc, PlanetPositionsState>(
              listener: (context, planetPositionsState) {},
              builder: (context, planetPositionsState) {
                return _buildBody(
                  context,
                  aspectsPointsState,
                  planetPositionsState,
                  ascendantState,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    AspectsPointsState aspectsPointsState,
    PlanetPositionsState planetPositionsState,
    AscendantState ascendantState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<AspectsPointsBloc>().add(GetAspectsPointsEvent());
        },
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(child: Introduction()),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: PlanetPositions(
                items: planetPositionsState.planetPositionsResponseEntity,
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AscendantAndHouses(
                item: ascendantState.ascendantResponseEntity,
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Aspects(
                aspects: aspectsPointsState.aspectsPointsResponseEntity,
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: CalculatedPoints(
                aspects: aspectsPointsState.aspectsPointsResponseEntity,
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 143,
      collapsedHeight: 143,
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.borderLight)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Header(title: "Natal Chart Report"),
            const SizedBox(height: 16),
            UserDataCard(),
          ],
        ),
      ),
    );
  }
}
