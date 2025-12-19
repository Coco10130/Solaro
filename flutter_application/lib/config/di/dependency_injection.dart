import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_application/features/personalization/data/datasource/search_places_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/repositories/search_places_repository_impl.dart';
import 'package:flutter_application/features/personalization/domain/repositories/search_places_repository.dart';
import 'package:flutter_application/features/personalization/domain/usecases/search_places_usecases.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  // ------------------ CORE ------------------ //
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());

  getIt.registerSingletonAsync<GoogleSignIn>(() async {
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize();
    return googleSignIn;
  });

  await getIt.allReady();




  // ------------------ AUTH ------------------ //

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

  
  
  
  // ------------------ PERSONALIZATION ------------------ //

  // -------- SEARCH PLACES -------- //
  getIt.registerLazySingleton<SearchPlacesRemoteDatasource>(
    () => SearchPlacesRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<SearchPlacesRepository>(
    () => SearchPlacesRepositoryImpl(
      searchPlacesRemoteDatasource: getIt<SearchPlacesRemoteDatasource>(),
    ),
  );

  getIt.registerLazySingleton<SearchPlacesUsecases>(
    () => SearchPlacesUsecases(
      searchPlacesRepository: getIt<SearchPlacesRepository>(),
    ),
  );

  getIt.registerFactory<SearchPlacesBloc>(
    () => SearchPlacesBloc(searchPlacesUsecases: getIt<SearchPlacesUsecases>()),
  );
}
