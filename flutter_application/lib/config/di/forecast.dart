import 'package:flutter_application/features/forecast/data/datasource/remote/forecast_remote_data_source.dart';
import 'package:flutter_application/features/forecast/domain/repository/forecast_repository.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_main_theme_use_case.dart';

import '../../features/forecast/data/repository/forecast_repository_impl.dart';
import '../../features/forecast/presentation/bloc/main_theme/main_theme_bloc.dart';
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
}

void _forecastBloc() {
  getIt.registerFactory<MainThemeBloc>(
    () => MainThemeBloc(getMainThemeUseCase: getIt()),
  );
}
