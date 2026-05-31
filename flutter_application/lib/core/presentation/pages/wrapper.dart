import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/challenge/challenge_bloc.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/compatibility_insights/compatibility_insights_bloc.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/main_theme/main_theme_bloc.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/metrics/metrics_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_horoscope/daily_horoscope_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_horoscope/daily_horoscope_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/personal_number/personal_number_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/transit/transit_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/transit/transit_event.dart';
import 'package:flutter_application/features/report/presentation/bloc/aspects_points/aspects_points_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/chart_planets/chart_planet_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/chart_planets/chart_planet_event.dart';
import 'package:flutter_application/features/report/presentation/bloc/planet_positions/planet_positions_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/saved_matches/saved_matches_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../features/auth/presentation/bloc/current_user/current_user_event.dart';
import '../../../features/forecast/presentation/bloc/challenge/challenge_event.dart';
import '../../../features/forecast/presentation/bloc/compatibility_insights/compatibility_insights_event.dart';
import '../../../features/forecast/presentation/bloc/growth_opportunity/growth_opportunity_bloc.dart';
import '../../../features/forecast/presentation/bloc/growth_opportunity/growth_opportunity_event.dart';
import '../../../features/forecast/presentation/bloc/main_theme/main_theme_event.dart';
import '../../../features/forecast/presentation/bloc/metrics/metrics_event.dart';
import '../../../features/home/presentation/bloc/daily_affirmation/daily_affirmation_bloc.dart';
import '../../../features/home/presentation/bloc/daily_affirmation/daily_affirmation_event.dart';
import '../../../features/home/presentation/bloc/personal_number/personal_number_event.dart';
import '../../../features/report/presentation/bloc/ascendant/ascendant_bloc.dart';
import '../../../features/report/presentation/bloc/ascendant/ascendant_event.dart';
import '../../../features/report/presentation/bloc/aspects_points/aspects_points_event.dart';
import '../../../features/report/presentation/bloc/planet_positions/planet_positions_event.dart';
import '../../../features/report/presentation/bloc/saved_matches/saved_matches_event.dart';
import '../ui/bottom_navigation_bar.dart';

class Wrapper extends StatelessWidget {
  final Widget child;

  const Wrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<DailyHoroscopeBloc>()..add(GetDailyHoroscopeEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<DailyAffirmationBloc>()..add(GetDailyAffirmationEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<PersonalNumberBloc>()..add(GetPersonalNumberEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<MainThemeBloc>()..add(GetMainThemeEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<MetricsBloc>()..add(GetMetricsEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<GrowthOpportunityBloc>()..add(GetGrowthOpportunityEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<ChallengeBloc>()..add(GetChallengeEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<CurrentUserBloc>()..add(GetCurrentUserEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<PlanetPositionsBloc>()..add(GetPlanetPositionsEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<AscendantBloc>()..add(GetAscendantEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<AspectsPointsBloc>()..add(GetAspectsPointsEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<CompatibilityInsightsBloc>()
                ..add(GetCompatibilityInsightsEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<SavedMatchesBloc>()..add(GetSavedMatchesEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<TransitBloc>()..add(GetTransitEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<ChartPlanetBloc>()..add(GetChartPlanet()),
        ),
      ],
      child: Scaffold(
        body: SafeArea(child: child),
        bottomNavigationBar: MyBottomNavigationBar(),
      ),
    );
  }
}
