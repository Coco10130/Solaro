import 'package:flutter_application/features/auth/domain/usecase/get_current_user_data_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';

import 'di_imports.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  await _registerCore();

  _auth();
}

// ==================== CORE ==================== //
Future<void> _registerCore() async {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

  await getIt.allReady();
}

// ==================== AUTH ==================== //
void _auth() {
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
    () => AuthLocalDatasource(secureStorage: getIt<SecureStorage>()),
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

  getIt.registerLazySingleton<GetCurrentUserDataUseCase>(
    () => GetCurrentUserDataUseCase(getIt<AuthRepository>()),
  );
}

void _authBlocs() {
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(registerUseCase: getIt<RegisterUseCase>()),
  );

  getIt.registerFactory<GetCurrentUserDataBloc>(
    () => GetCurrentUserDataBloc(
      getCurrentUserDataUseCase: getIt<GetCurrentUserDataUseCase>(),
    ),
  );
}
