import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/di/personalization/place.dart';
import 'package:flutter_application/features/personalization/data/datasource/remote/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/repository/personalization_repository_impl.dart';
import 'package:flutter_application/features/personalization/domain/repository/personalization_repository.dart';
import 'package:flutter_application/features/personalization/domain/usecase/personalization_use_case.dart';

import '../../../features/personalization/presentation/bloc/personalization/personalization_bloc.dart';

void personalization() {
  _personalizationDataSource();
  _personalizationRepository();
  _personalizationUseCase();
  _personalizationBloc();

  place();
}

void _personalizationDataSource() {
  getIt.registerLazySingleton<PersonalizationRemoteDatasource>(
    () => PersonalizationRemoteDatasource(apiClient: getIt()),
  );
}

void _personalizationRepository() {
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
  getIt.registerFactory<PersonalizationBloc>(
    () => PersonalizationBloc(personalizationUseCase: getIt()),
  );
}
