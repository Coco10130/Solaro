import 'package:flutter_application/features/forecast/data/datasource/remote/forecast_remote_data_source.dart';
import 'package:flutter_application/features/forecast/domain/repository/forecast_repository.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_challenge_use_case.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_compatibility_insights_use_case.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_growth_opportunity_use_case.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_main_theme_use_case.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_metrics_use_case.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/challenge/challenge_bloc.dart';
import 'package:flutter_application/features/home/domain/usecases/get_transit_use_case.dart';
import 'package:flutter_application/features/home/presentation/bloc/transit/transit_bloc.dart';

import '../../features/forecast/data/repository/forecast_repository_impl.dart';
import '../../features/forecast/presentation/bloc/compatibility_insights/compatibility_insights_bloc.dart';
import '../../features/forecast/presentation/bloc/growth_opportunity/growth_opportunity_bloc.dart';
import '../../features/forecast/presentation/bloc/main_theme/main_theme_bloc.dart';
import '../../features/forecast/presentation/bloc/metrics/metrics_bloc.dart';
import 'dependency_injection.dart';

void forecast() {
  _forecastDataSource();
  _forecastRepositories();
  _forecastUseCase();
  _forecastBloc();
}

void _forecastDataSource() {
  getIt.registerLazySingleton<ForecastRemoteDataSource>(
    () => ForecastRemoteDataSource(apiClient: getIt()),
  );
}

void _forecastRepositories() {
  getIt.registerLazySingleton<ForecastRepository>(
    () => ForecastRepositoryImpl(forecastRemoteDataSource: getIt()),
  );
}

void _forecastUseCase() {
  getIt.registerLazySingleton<GetMainThemeUseCase>(
    () => GetMainThemeUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetMetricsUseCase>(
    () => GetMetricsUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetGrowthOpportunityUseCase>(
    () => GetGrowthOpportunityUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetChallengeUseCase>(
    () => GetChallengeUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetCompatibilityInsightsUseCase>(
    () => GetCompatibilityInsightsUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetTransitUseCase>(
    () => GetTransitUseCase(getIt()),
  );
}

void _forecastBloc() {
  getIt.registerFactory<MainThemeBloc>(
    () => MainThemeBloc(getMainThemeUseCase: getIt()),
  );

  getIt.registerFactory<MetricsBloc>(
    () => MetricsBloc(getMetricsUseCase: getIt()),
  );

  getIt.registerFactory<GrowthOpportunityBloc>(
    () => GrowthOpportunityBloc(getGrowthOpportunityUseCase: getIt()),
  );

  getIt.registerFactory<ChallengeBloc>(
    () => ChallengeBloc(getChallengeUseCase: getIt()),
  );

  getIt.registerFactory<CompatibilityInsightsBloc>(
    () => CompatibilityInsightsBloc(getCompatibilityInsightsUseCase: getIt()),
  );

  getIt.registerFactory<TransitBloc>(
    () => TransitBloc(getTransitUseCase: getIt()),
  );
}
