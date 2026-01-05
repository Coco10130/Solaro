import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/connect/data/datasource/remote/check_compatibility_remote_data_resource.dart';
import 'package:flutter_application/features/connect/data/repository/compatibility_repository_impl.dart';
import 'package:flutter_application/features/connect/domain/repository/compatibility_repository.dart';
import 'package:flutter_application/features/connect/domain/usecase/check_compatibility_use_case.dart';
import 'package:flutter_application/features/connect/domain/usecase/save_compatibility_match_use_case.dart';
import 'package:flutter_application/features/connect/presentation/bloc/check_compatibility/check_compatibility_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/save_compatibility_match/save_compatibility_match_bloc.dart';

void connect() {
  _connectDataSource();
  _connectRepository();
  _connectUseCase();
  _connectBloc();
}

void _connectDataSource() {
  getIt.registerLazySingleton<CheckCompatibilityRemoteDataResource>(
    () => CheckCompatibilityRemoteDataResource(apiClient: getIt()),
  );
}

void _connectRepository() {
  getIt.registerLazySingleton<CompatibilityRepository>(
    () => CompatibilityRepositoryImpl(
      checkCompatibilityRemoteDataResource: getIt(),
    ),
  );
}

void _connectUseCase() {
  getIt.registerLazySingleton<CheckCompatibilityUseCase>(
    () => CheckCompatibilityUseCase(getIt()),
  );
  getIt.registerLazySingleton<SaveCompatibilityMatchUseCase>(
    () => SaveCompatibilityMatchUseCase(getIt()),
  );
}

void _connectBloc() {
  getIt.registerFactory<CheckCompatibilityBloc>(
    () => CheckCompatibilityBloc(checkCompatibilityUseCase: getIt()),
  );
  getIt.registerFactory<SaveCompatibilityMatchBloc>(
    () => SaveCompatibilityMatchBloc(saveCompatibilityMatchUseCase: getIt()),
  );
}
