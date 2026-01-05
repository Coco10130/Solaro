import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/profile/data/datasource/remote/saved_compatibility_remote_data_source.dart';
import 'package:flutter_application/features/profile/data/repository/saved_compatibility_repository_impl.dart';
import 'package:flutter_application/features/profile/domain/repository/saved_compatibility_repository.dart';
import 'package:flutter_application/features/profile/domain/usecase/get_saved_compatibility_use_case.dart';
import 'package:flutter_application/features/profile/presentation/bloc/get_saved_compatibility/get_saved_compatibility_bloc.dart';

void profile() {
  _profileDataSource();
  _profileRepository();
  _profileUseCase();
  _profileBloc();
}

void _profileDataSource() {
  getIt.registerLazySingleton<SavedCompatibilityRemoteDataSource>(
    () => SavedCompatibilityRemoteDataSource(apiClient: getIt()),
  );
}

void _profileRepository() {
  getIt.registerLazySingleton<SavedCompatibilityRepository>(
    () => SavedCompatibilityRepositoryImpl(
      savedCompatibilityRemoteDataSource: getIt(),
    ),
  );
}

void _profileUseCase() {
  getIt.registerLazySingleton<GetSavedCompatibilityUseCase>(
    () => GetSavedCompatibilityUseCase(getIt()),
  );
}

void _profileBloc() {
  getIt.registerFactory<GetSavedCompatibilityBloc>(
    () => GetSavedCompatibilityBloc(getSavedCompatibilityUseCase: getIt()),
  );
}
