import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/presentation/bloc/natal_chart/natal_chart_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/header.dart';
import '../../../../core/presentation/ui/scroll_animated_item.dart';
import '../bloc/ascendant/ascendant_bloc.dart';
import '../bloc/ascendant/ascendant_event.dart';
import '../bloc/aspects_points/aspects_points_bloc.dart';
import '../bloc/aspects_points/aspects_points_event.dart';
import '../bloc/planet_positions/planet_positions_bloc.dart';
import '../bloc/planet_positions/planet_positions_event.dart';
import '../bloc/saved_matches/saved_matches_bloc.dart';
import '../bloc/saved_matches/saved_matches_event.dart';
import '../widgets/ascendant_and_houses.dart';
import '../widgets/aspects.dart';
import '../widgets/calculated_points.dart';
import '../widgets/chart_overview/introduction.dart';
import '../widgets/planet_positions.dart';
import '../widgets/save_matches.dart';
import '../widgets/user_data_card.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  static const _sliversSpacing = SliverToBoxAdapter(
    child: SizedBox(height: 24),
  );

  @override
  Widget build(BuildContext context) {
    final savedMatchesState = context.watch<SavedMatchesBloc>().state;
    final aspectsPointsState = context.watch<AspectsPointsBloc>().state;
    final ascendantState = context.watch<AscendantBloc>().state;
    final planetPositionsState = context.watch<PlanetPositionsBloc>().state;
    final chartPlanetState = context.watch<NatalChartBloc>().state;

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
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_introduction',
                child: Introduction(
                  state: chartPlanetState,
                  ascendantState: ascendantState,
                  isReport: true,
                ),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_planet_positions',
                child: PlanetPositions(state: planetPositionsState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_ascendant',
                animationType: ScrollAnimationType.fadeInLeft,
                child: AscendantAndHouses(state: ascendantState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_aspects',
                child: Aspects(state: aspectsPointsState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_saved_matches',
                child: SaveMatches(state: savedMatchesState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'report_calculated_points',
                animationType: ScrollAnimationType.zoomIn,
                child: CalculatedPoints(state: aspectsPointsState),
              ),
            ),
            _sliversSpacing,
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
