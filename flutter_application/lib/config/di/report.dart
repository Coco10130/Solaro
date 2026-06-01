import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/report/data/datasource/remote/report_remote_datasource.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';
import 'package:flutter_application/features/report/domain/usecase/get_ascendant_use_case.dart';
import 'package:flutter_application/features/report/domain/usecase/get_aspect_points_use_case.dart';
import 'package:flutter_application/features/report/domain/usecase/get_chart_planets_use_case.dart';
import 'package:flutter_application/features/report/domain/usecase/get_natal_planet_details_use_case.dart';
import 'package:flutter_application/features/report/domain/usecase/get_planet_positions_use_case.dart';
import 'package:flutter_application/features/report/presentation/bloc/aspects_points/aspects_points_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/chart_planets/chart_planet_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/natal_planet_details/natal_planet_details_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/planet_positions/planet_positions_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/saved_matches/saved_matches_bloc.dart';

import '../../core/network/api_client.dart';
import '../../features/report/data/repository/report_repository_impl.dart';
import '../../features/report/domain/usecase/get_saved_matches_use_case.dart';
import '../../features/report/presentation/bloc/ascendant/ascendant_bloc.dart';

void report() {
  _reportDataSource();
  _reportRepositories();
  _reportUseCase();
  _reportBloc();
}

void _reportDataSource() {
  getIt.registerLazySingleton<ReportRemoteDatasource>(
    () => ReportRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
}

void _reportRepositories() {
  getIt.registerLazySingleton<ReportRepository>(
    () => ReportRepositoryImpl(reportRemoteDatasource: getIt()),
  );
}

void _reportUseCase() {
  getIt.registerLazySingleton<GetPlanetPositionsUseCase>(
    () => GetPlanetPositionsUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetAscendantUseCase>(
    () => GetAscendantUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetAspectPointsUseCase>(
    () => GetAspectPointsUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetSavedMatchesUseCase>(
    () => GetSavedMatchesUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetChartPlanetsUseCase>(
    () => GetChartPlanetsUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetNatalPlanetDetailsUseCase>(
    () => GetNatalPlanetDetailsUseCase(getIt()),
  );
}

void _reportBloc() {
  getIt.registerFactory<PlanetPositionsBloc>(
    () => PlanetPositionsBloc(getPlanetPositionsUseCase: getIt()),
  );

  getIt.registerFactory<AscendantBloc>(
    () => AscendantBloc(getAscendantUseCase: getIt()),
  );

  getIt.registerFactory<AspectsPointsBloc>(
    () => AspectsPointsBloc(getAspectPointsUseCase: getIt()),
  );

  getIt.registerFactory<SavedMatchesBloc>(
    () => SavedMatchesBloc(getSavedMatchesUseCase: getIt()),
  );

  getIt.registerFactory<ChartPlanetBloc>(
    () => ChartPlanetBloc(getChartPlanetsUseCase: getIt()),
  );

  getIt.registerFactory<NatalPlanetDetailsBloc>(
    () => NatalPlanetDetailsBloc(getNatalPlanetDetailsUseCase: getIt()),
  );
}
