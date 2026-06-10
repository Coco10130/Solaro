import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/repository/home_repository_impl.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';
import 'package:flutter_application/features/home/domain/usecases/get_daily_affirmation_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/get_daily_horoscope_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/get_personal_number_use_case.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_affirmation/daily_affirmation_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_horoscope/daily_horoscope_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/personal_number/personal_number_bloc.dart';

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

  getIt.registerLazySingleton<GetDailyAffirmationUseCase>(
    () => GetDailyAffirmationUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetPersonalNumberUseCase>(
    () => GetPersonalNumberUseCase(getIt()),
  );
}

void _homeBloc() {
  getIt.registerFactory<DailyHoroscopeBloc>(
    () => DailyHoroscopeBloc(getDailyHoroscopeUseCase: getIt()),
  );

  getIt.registerFactory<DailyAffirmationBloc>(
    () => DailyAffirmationBloc(getDailyAffirmationUseCase: getIt()),
  );

  getIt.registerFactory<PersonalNumberBloc>(
    () => PersonalNumberBloc(getPersonalNumberUseCase: getIt()),
  );
}
