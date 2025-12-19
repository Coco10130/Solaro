import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_headers.dart';
import 'package:flutter_application/core/network/auth_interceptor.dart';
import 'package:flutter_application/core/network/logging_interceptor.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/auth/domain/usecases/auth_login_use_cases.dart';
import 'package:flutter_application/features/auth/domain/usecases/auth_register_use_cases.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_application/features/home/data/datasource/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/repositories/home_repository_impl.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_application/features/personalization/data/datasource/places_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/repositories/places_repository_impl.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';
import 'package:flutter_application/features/personalization/domain/usecases/retrieve_place_usecases.dart';
import 'package:flutter_application/features/personalization/domain/usecases/search_places_usecases.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/retrievePlaces/retrieve_places_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  // ------------------ CORE ------------------ //
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(getIt<Dio>(), getIt<AuthInterceptor>()),
  );
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiHeaders>(
    () => ApiHeaders(secureStorage: getIt<SecureStorage>()),
  );

  getIt.registerLazySingleton<AuthInterceptor>(
    () => AuthInterceptor(apiHeaders: getIt<ApiHeaders>()),
  );
  getIt.registerLazySingleton<LoggingInterceptor>(() => LoggingInterceptor());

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
  getIt.registerLazySingleton<AuthLoginUseCases>(
    () => AuthLoginUseCases(authRepository: getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<AuthRegisterUseCases>(
    () => AuthRegisterUseCases(authRepository: getIt<AuthRepository>()),
  );
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      authLoginUseCases: getIt<AuthLoginUseCases>(),
      authRegisterUseCases: getIt<AuthRegisterUseCases>(),
    ),
  );







  // ------------------ PERSONALIZATION ------------------ //

  // -------- SEARCH PLACES -------- //
  getIt.registerLazySingleton<PlacesRemoteDatasource>(
    () => PlacesRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<PlacesRepository>(
    () => PlacesRepositoryImpl(
      placesRemoteDatasource: getIt<PlacesRemoteDatasource>(),
    ),
  );
  getIt.registerLazySingleton<SearchPlacesUsecases>(
    () => SearchPlacesUsecases(
      placesRepository: getIt<PlacesRepository>(),
    ),
  );
  getIt.registerLazySingleton<RetrievePlaceUsecases>(
    () => RetrievePlaceUsecases(
      placesRepository: getIt<PlacesRepository>(),
    ),
  );
  getIt.registerFactory<SearchPlacesBloc>(
    () => SearchPlacesBloc(searchPlacesUsecases: getIt<SearchPlacesUsecases>()),
  );
  getIt.registerFactory<RetrievePlacesBloc>(
    () => RetrievePlacesBloc(retrievePlaceUsecases: getIt<RetrievePlaceUsecases>()),
  );






  // ------------------ HOME ------------------ //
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
