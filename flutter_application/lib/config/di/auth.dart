import 'package:flutter_application/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/current_user/current_user_bloc.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage.dart';
import '../../features/auth/data/datasource/local/auth_local_datasource.dart';
import '../../features/auth/data/datasource/remote/auth_remote_datasource.dart';
import '../../features/auth/data/repository/auth_repository_impl.dart';
import '../../features/auth/domain/repository/auth_repository.dart';
import '../../features/auth/domain/usecases/login_use_case.dart';
import '../../features/auth/domain/usecases/logout_use_case.dart';
import '../../features/auth/domain/usecases/register_use_case.dart';
import '../../features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'dependency_injection.dart';
import 'package:google_sign_in/google_sign_in.dart';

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
    await googleSignIn.initialize(
      serverClientId: "250745176142-3g2u0hveeip8cigjjs81a1q1m8mnhmg9.apps.googleusercontent.com"
    );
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
      // userBox: getIt(),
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

  getIt.registerLazySingleton<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );
}

void _authBlocs() {
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      registerUseCase: getIt<RegisterUseCase>(),
      loginUseCase: getIt<LoginUseCase>(),
      logoutUseCase: getIt<LogoutUseCase>(),
    ),
  );

  getIt.registerFactory<CurrentUserBloc>(
    () =>
        CurrentUserBloc(getCurrentUserUseCase: getIt<GetCurrentUserUseCase>()),
  );
}
