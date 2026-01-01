import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/repository/home_repository_impl.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';
import 'package:flutter_application/features/home/domain/usecases/cosmic_tips_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/daily_cosmic_insight_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/daily_guidance_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/daily_status_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/elemental_insight_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/natal_summary_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/planetary_hours_info_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/planetary_hours_use_case.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_bloc.dart';

void home() {
  _homeDataSource();
  _homeRepository();
  _homeUseCase();
  _homeBloc();
}

void _homeDataSource() {
  getIt.registerLazySingleton<HomeRemoteDatasource>(
    () => HomeRemoteDatasource(apiClient: getIt()),
  );
}

void _homeRepository() {
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(homeRemoteDatasource: getIt()),
  );
}

void _homeUseCase() {
  getIt.registerLazySingleton<NatalSummaryUseCase>(
    () => NatalSummaryUseCase(getIt()),
  );
  getIt.registerLazySingleton<DailyStatusUseCase>(
    () => DailyStatusUseCase(getIt()),
  );
  getIt.registerLazySingleton<CosmicTipsUseCase>(
    () => CosmicTipsUseCase(getIt()),
  );
  getIt.registerLazySingleton<PlanetaryHoursUseCase>(
    () => PlanetaryHoursUseCase(getIt()),
  );
  getIt.registerLazySingleton<DailyCosmicInsightUseCase>(
    () => DailyCosmicInsightUseCase(getIt()),
  );
  getIt.registerLazySingleton<ElementalInsightUseCase>(
    () => ElementalInsightUseCase(getIt()),
  );
  getIt.registerLazySingleton<DailyGuidanceUseCase>(
    () => DailyGuidanceUseCase(getIt()),
  );
  getIt.registerLazySingleton<PlanetaryHoursInfoUseCase>(
    () => PlanetaryHoursInfoUseCase(getIt()),
  );
}

void _homeBloc() {
  getIt.registerFactory<HomeBloc>(
    () => HomeBloc(
      natalSummaryUseCase: getIt(),
      dailyStatusUseCase: getIt(),
      cosmicTipsUseCase: getIt(),
      planetaryHoursUseCase: getIt(),
      dailyCosmicInsightUseCase: getIt(),
      elementalInsightUseCase: getIt(),
      dailyGuidanceUseCase: getIt(),
      planetaryHoursInfoUseCase: getIt(),
    ),
  );
}
