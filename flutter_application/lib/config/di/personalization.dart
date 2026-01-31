import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/personalization/data/datasource/remote/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/domain/repository/personalization_repository.dart';
import 'package:flutter_application/features/personalization/domain/usecase/personalization_use_case.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';

import '../../core/network/api_client.dart';
import '../../features/personalization/data/repository/personalization_repository_impl.dart';
import '../../features/personalization/presentation/bloc/create_user_details/create_user_details_bloc.dart';

void personalization() {
  _personalizationDataSource();
  _personalizationRepositories();
  _personalizationUseCase();
  _personalizationBloc();
}

void _personalizationDataSource() {
  getIt.registerLazySingleton<PersonalizationRemoteDatasource>(
    () => PersonalizationRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
}

void _personalizationRepositories() {
  getIt.registerLazySingleton<PersonalizationRepository>(
    () =>
        PersonalizationRepositoryImpl(personalizationRemoteDatasource: getIt()),
  );
}

void _personalizationUseCase() {
  getIt.registerLazySingleton<PersonalizationUseCase>(
    () => PersonalizationUseCase(getIt()),
  );
}

void _personalizationBloc() {
  getIt.registerFactory<PersonalizationBloc>(() => PersonalizationBloc());
  getIt.registerFactory<CreateUserDetailsBloc>(
    () => CreateUserDetailsBloc(personalizationUseCase: getIt()),
  );
}
