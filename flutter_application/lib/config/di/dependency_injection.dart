import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_application/features/home/data/datasources/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/repositories/home_repository_impl.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_local_datasource.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/repositories/personalization_repository_impl.dart';
import 'package:flutter_application/features/personalization/domain/repositories/personalization_repository.dart';
import 'package:flutter_application/features/personalization/domain/usecases/personalization_use_cases.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  // ------------------ CORE ------------------ //
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(getIt<Dio>(), getIt<SecureStorage>()),
  );

  // Google Sign In - async initialization for v7
  getIt.registerSingletonAsync<GoogleSignIn>(() async {
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize();
    return googleSignIn;
  });

  // IMPORTANT: Wait for async registrations to complete
  await getIt.allReady();

  // ------------------ AUTH ------------------ //
  // Register AFTER allReady() so GoogleSignIn is available

  getIt.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasource(
      apiClient: getIt<ApiClient>(),
      googleSignIn: getIt<GoogleSignIn>(),
    ),
  );

  getIt.registerLazySingleton<AuthLocalDatasource>(
    () => AuthLocalDatasource(secureStorage: getIt<SecureStorage>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDatasource: getIt<AuthRemoteDatasource>(),
      authLocalDatasource: getIt<AuthLocalDatasource>(),
    ),
  );

  getIt.registerLazySingleton<AuthUseCases>(
    () => AuthUseCases(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(authUseCases: getIt<AuthUseCases>()),
  );

  // PERSONALIZATION
  getIt.registerLazySingleton<PersonalizationRemoteDatasource>(
    () => PersonalizationRemoteDatasource(
      apiClient: getIt<ApiClient>(),
      googleSignIn: getIt<GoogleSignIn>(),
    ),
  );

  getIt.registerLazySingleton<PersonalizationLocalDatasource>(
    () => PersonalizationLocalDatasource(secureStorage: getIt<SecureStorage>()),
  );

  getIt.registerLazySingleton<PersonalizationRepository>(
    () => PersonalizationRepositoryImpl(
      personalizationRemoteDatasource: getIt<PersonalizationRemoteDatasource>(),
      personalizationLocalDatasource: getIt<PersonalizationLocalDatasource>(),
    ),
  );

  getIt.registerLazySingleton<PersonalizationUseCases>(
    () => PersonalizationUseCases(
      personalizationRepository: getIt<PersonalizationRepository>(),
    ),
  );

  // HOME
  getIt.registerLazySingleton<HomeRemoteDatasource>(
    () => HomeRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () =>
        HomeRepositoryImpl(homeRemoteDatasource: getIt<HomeRemoteDatasource>()),
  );

  getIt.registerLazySingleton<HomeUseCases>(
    () => HomeUseCases(homeRepository: getIt<HomeRepository>()),
  );

  getIt.registerFactory<HomeBloc>(
    () => HomeBloc(homeUseCases: getIt<HomeUseCases>()),
  );
}
