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

import '../../../../core/presentation/pages/error_screen.dart';
import '../../../../core/presentation/pages/loading_screen.dart';
import '../../../../core/presentation/ui/animated_item.dart';
import '../bloc/ascendant/ascendant_bloc.dart';
import '../bloc/ascendant/ascendant_event.dart';
import '../bloc/ascendant/ascendant_state.dart';
import '../bloc/aspects_points/aspects_points_bloc.dart';
import '../bloc/aspects_points/aspects_points_state.dart';
import '../bloc/planet_positions/planet_positions_bloc.dart';
import '../bloc/planet_positions/planet_positions_event.dart';
import '../bloc/planet_positions/planet_positions_state.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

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
                return _buildContent(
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

  Widget _buildContent(
    BuildContext context,
    AspectsPointsState aspectsPointsState,
    PlanetPositionsState planetPositionsState,
    AscendantState ascendantState,
  ) {
    final isLoading =
        aspectsPointsState.status == AspectsPointsStateStatus.loading ||
        planetPositionsState.status == PlanetPositionsStateStatus.loading ||
        ascendantState.status == AscendantStateStatus.loading;

    final isError =
        aspectsPointsState.status == AspectsPointsStateStatus.error ||
        planetPositionsState.status == PlanetPositionsStateStatus.failure ||
        ascendantState.status == AscendantStateStatus.failure;

    final isSuccess =
        aspectsPointsState.status == AspectsPointsStateStatus.success &&
        planetPositionsState.status == PlanetPositionsStateStatus.success &&
        ascendantState.status == AscendantStateStatus.success;

    if (isLoading) {
      return const LoadingScreen();
    }

    if (isError) {
      return ErrorScreen(
        errorMessage:
            "An error occurred while loading your report. Please try again.",
        onTap: () {
          context.read<AspectsPointsBloc>().add(GetAspectsPointsEvent());
          context.read<PlanetPositionsBloc>().add(GetPlanetPositionsEvent());
          context.read<AscendantBloc>().add(GetAscendantEvent());
        },
      );
    }

    if (!isSuccess) return const SizedBox.shrink();

    // Trigger animation when content is ready
    _animationController.forward(from: 0);

    return _buildBody(
      context,
      aspectsPointsState,
      planetPositionsState,
      ascendantState,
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
          context.read<PlanetPositionsBloc>().add(GetPlanetPositionsEvent());
          context.read<AscendantBloc>().add(GetAscendantEvent());
        },
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 100,
                child: const Introduction(),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 200,
                child: PlanetPositions(
                  items: planetPositionsState.planetPositionsResponseEntity,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 300,
                child: AscendantAndHouses(
                  item: ascendantState.ascendantResponseEntity,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 400,
                child: Aspects(
                  aspects: aspectsPointsState.aspectsPointsResponseEntity,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 500,
                child: CalculatedPoints(
                  aspects: aspectsPointsState.aspectsPointsResponseEntity,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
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
      flexibleSpace: AnimatedItem(
        animation: _animationController,
        delay: 0,
        child: Container(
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
      ),
    );
  }
}
