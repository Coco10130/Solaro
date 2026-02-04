import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/report/data/datasource/remote/report_remote_datasource.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';
import 'package:flutter_application/features/report/domain/usecase/get_planet_positions_use_case.dart';
import 'package:flutter_application/features/report/presentation/bloc/planet_positions/planet_positions_bloc.dart';

import '../../core/network/api_client.dart';
import '../../features/report/data/repository/report_repository_impl.dart';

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
}

void _reportBloc() {
  getIt.registerFactory<PlanetPositionsBloc>(
    () => PlanetPositionsBloc(getPlanetPositionsUseCase: getIt()),
  );
}
