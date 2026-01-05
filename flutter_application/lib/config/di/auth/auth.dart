import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/auth/domain/usecase/get_current_user_data_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecase/login_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecase/logout_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';

import '../../../features/auth/data/datasource/local/auth_local_datasource.dart';
import '../../../features/auth/data/datasource/remote/auth_remote_datasource.dart';
import '../../../features/auth/data/repository/auth_repository_impl.dart';
import '../../../features/auth/domain/repository/auth_repository.dart';
import '../../../features/auth/domain/usecase/register_use_case.dart';
import '../../../features/auth/presentation/bloc/auth/auth_bloc.dart';
import '../di_imports.dart';

void auth() {
  // Data Sources
  _authDataSources();

  // Repositories
  _authRepositories();

  // Use Cases
  _authUseCases();

  // BLoCs
  _authBlocs();
}

void _authDataSources() {
  getIt.registerSingletonAsync<GoogleSignIn>(() async {
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize();
    return googleSignIn;
  });

  getIt.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasource(
      apiClient: getIt<ApiClient>(),
      googleSignIn: getIt<GoogleSignIn>(),
    ),
  );

  getIt.registerLazySingleton<AuthLocalDatasource>(
    () => AuthLocalDatasource(
      secureStorage: getIt<SecureStorage>(),
      userBox: getIt(),
    ),
  );
}

void _authRepositories() {
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDatasource: getIt<AuthRemoteDatasource>(),
      authLocalDatasource: getIt<AuthLocalDatasource>(),
    ),
  );
}

void _authUseCases() {
  getIt.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<GetCurrentUserDataUseCase>(
    () => GetCurrentUserDataUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );
}

void _authBlocs() {
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      loginUseCase: getIt<LoginUseCase>(),
      registerUseCase: getIt<RegisterUseCase>(),
      logoutUseCase: getIt<LogoutUseCase>(),
    ),
  );

  getIt.registerFactory<GetCurrentUserDataBloc>(
    () => GetCurrentUserDataBloc(
      getCurrentUserDataUseCase: getIt<GetCurrentUserDataUseCase>(),
    ),
  );
}
