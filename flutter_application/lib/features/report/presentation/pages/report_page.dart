import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/scroll_animated_item.dart';
import 'package:flutter_application/features/report/presentation/bloc/aspects_points/aspects_points_event.dart';
import 'package:flutter_application/features/report/presentation/widgets/ascendant_and_houses.dart';
import 'package:flutter_application/features/report/presentation/widgets/aspects.dart';
import 'package:flutter_application/features/report/presentation/widgets/calculated_points.dart';
import 'package:flutter_application/features/report/presentation/widgets/introduction.dart';
import 'package:flutter_application/features/report/presentation/widgets/planet_positions.dart';
import 'package:flutter_application/features/report/presentation/widgets/save_matches.dart';
import 'package:flutter_application/features/report/presentation/widgets/user_data_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/pages/error_screen.dart';
import '../../../../core/presentation/pages/loading_screen.dart';
import '../bloc/ascendant/ascendant_bloc.dart';
import '../bloc/ascendant/ascendant_event.dart';
import '../bloc/ascendant/ascendant_state.dart';
import '../bloc/aspects_points/aspects_points_bloc.dart';
import '../bloc/aspects_points/aspects_points_state.dart';
import '../bloc/planet_positions/planet_positions_bloc.dart';
import '../bloc/planet_positions/planet_positions_event.dart';
import '../bloc/planet_positions/planet_positions_state.dart';
import '../bloc/saved_matches/saved_matches_bloc.dart';
import '../bloc/saved_matches/saved_matches_event.dart';
import '../bloc/saved_matches/saved_matches_state.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SavedMatchesBloc, SavedMatchesState>(
      listener: (context, savedMatchesState) {
        log(
          "SavedMatchesState changed: ${savedMatchesState.status}, error: ${savedMatchesState.errorMessage}, matches count: ${savedMatchesState.matches?.length}",
        );
      },
      builder: (context, savedMatchesState) {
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
                      savedMatchesState,
                    );
                  },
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
    SavedMatchesState savedMatchesState,
  ) {
    final isLoading =
        aspectsPointsState.status == AspectsPointsStateStatus.loading ||
        planetPositionsState.status == PlanetPositionsStateStatus.loading ||
        ascendantState.status == AscendantStateStatus.loading ||
        savedMatchesState.status == SavedMatchesStateStatus.loading;

    final isError =
        aspectsPointsState.status == AspectsPointsStateStatus.error ||
        planetPositionsState.status == PlanetPositionsStateStatus.failure ||
        ascendantState.status == AscendantStateStatus.failure ||
        savedMatchesState.status == SavedMatchesStateStatus.failure;

    final isSuccess =
        aspectsPointsState.status == AspectsPointsStateStatus.success &&
        planetPositionsState.status == PlanetPositionsStateStatus.success &&
        ascendantState.status == AscendantStateStatus.success &&
        savedMatchesState.status == SavedMatchesStateStatus.success;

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
          context.read<SavedMatchesBloc>().add(GetSavedMatchesEvent());
        },
      );
    }

    if (!isSuccess) return const SizedBox.shrink();

    return _buildBody(
      context,
      aspectsPointsState,
      planetPositionsState,
      ascendantState,
      savedMatchesState,
    );
  }

  Widget _buildBody(
    BuildContext context,
    AspectsPointsState aspectsPointsState,
    PlanetPositionsState planetPositionsState,
    AscendantState ascendantState,
    SavedMatchesState savedMatchesState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<AspectsPointsBloc>().add(GetAspectsPointsEvent());
          context.read<PlanetPositionsBloc>().add(GetPlanetPositionsEvent());
          context.read<AscendantBloc>().add(GetAscendantEvent());
          context.read<SavedMatchesBloc>().add(GetSavedMatchesEvent());
        },
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_introduction',
                child: const Introduction(),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_planet_positions',
                child: PlanetPositions(
                  items: planetPositionsState.planetPositionsResponseEntity,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_ascendant',
                animationType: ScrollAnimationType.fadeInLeft,
                child: AscendantAndHouses(
                  item: ascendantState.ascendantResponseEntity,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_aspects',
                child: Aspects(
                  aspects: aspectsPointsState.aspectsPointsResponseEntity,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_saved_matches',
                child: SaveMatches(matches: savedMatchesState.matches),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_calculated_points',
                animationType: ScrollAnimationType.zoomIn,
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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: FadeInDown(
        duration: const Duration(milliseconds: 600),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Theme.of(context).dividerColor),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Header(title: "Natal Chart Report"),
              const SizedBox(height: 16),
              FadeInLeft(
                delay: const Duration(milliseconds: 200),
                child: UserDataCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
