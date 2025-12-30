import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/personalization/data/datasource/remote/place_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/repository/place_repository_impl.dart';
import 'package:flutter_application/features/personalization/domain/repository/place_repository.dart';
import 'package:flutter_application/features/personalization/domain/usecase/place_use_case.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_bloc.dart';

import '../di_imports.dart';

void place() {
  _placeDataSource();
  _placeRepositories();
  _placeUseCase();
  _placeBloc();
}

void _placeDataSource() {
  getIt.registerLazySingleton<PlaceRemoteDatasource>(
    () => PlaceRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
}

void _placeRepositories() {
  getIt.registerLazySingleton<PlaceRepository>(
    () => PlaceRepositoryImpl(placeRemoteDatasource: getIt()),
  );
}

void _placeUseCase() {
  getIt.registerLazySingleton<PlaceUseCase>(() => PlaceUseCase(getIt()));
}

void _placeBloc() {
  getIt.registerFactory<PlaceBloc>(() => PlaceBloc(placeUseCase: getIt()));
}
