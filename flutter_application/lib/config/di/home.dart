import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/repository/home_repository_impl.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';
import 'package:flutter_application/features/home/domain/usecases/get_daily_horoscope_use_case.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_horoscope/daily_horoscope_bloc.dart';

void home() {
  _homeDataSource();
  _homeRepositories();
  _homeUseCase();
  _homeBloc();
}

void _homeDataSource() {
  getIt.registerLazySingleton<HomeRemoteDatasource>(
    () => HomeRemoteDatasource(apiClient: getIt()),
  );
}

void _homeRepositories() {
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(homeRemoteDatasource: getIt()),
  );
}

void _homeUseCase() {
  getIt.registerLazySingleton<GetDailyHoroscopeUseCase>(
    () => GetDailyHoroscopeUseCase(getIt()),
  );
}

void _homeBloc() {
  getIt.registerFactory<DailyHoroscopeBloc>(
    () => DailyHoroscopeBloc(getDailyHoroscopeUseCase: getIt()),
  );
}
