import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/repository/home_repository_impl.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';
import 'package:flutter_application/features/home/domain/usecases/natal_summary_use_case.dart';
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
}

void _homeBloc() {
  getIt.registerFactory<HomeBloc>(() => HomeBloc(natalSummaryUseCase: getIt()));
}
