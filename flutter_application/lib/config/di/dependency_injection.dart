import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/auth/domain/usecases/auth_login_use_cases.dart';
import 'package:flutter_application/features/auth/domain/usecases/auth_register_use_cases.dart';
import 'package:flutter_application/features/auth/domain/usecases/logout_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_application/features/home/data/datasources/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/repositories/home_repository_impl.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_application/features/personalization/data/datasources/places_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_local_datasource.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/repositories/personalization_repository_impl.dart';
import 'package:flutter_application/features/personalization/data/repositories/places_repository_impl.dart';
import 'package:flutter_application/features/personalization/domain/repositories/personalization_repository.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';
import 'package:flutter_application/features/personalization/domain/usecases/personalization_use_cases.dart';
import 'package:flutter_application/features/personalization/domain/usecases/retrieve_place_usecases.dart';
import 'package:flutter_application/features/personalization/domain/usecases/search_places_usecases.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/retrievePlaces/retrieve_places_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  // Core dependencies
  await _registerCore();

  // Feature modules
  _registerAuth();
  _registerHome();
  _registerPersonalization();
}

// ==================== CORE ==================== //
Future<void> _registerCore() async {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(getIt<Dio>(), getIt<SecureStorage>()),
  );

  getIt.registerSingletonAsync<GoogleSignIn>(() async {
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize();
    return googleSignIn;
  });

  await getIt.allReady();
}

// ==================== AUTH ==================== //
void _registerAuth() {
  // Data Sources
  _registerAuthDataSources();

  // Repositories
  _registerAuthRepositories();

  // Use Cases
  _registerAuthUseCases();

  // BLoCs
  _registerAuthBlocs();
}

void _registerAuthDataSources() {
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

void _registerAuthRepositories() {
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDatasource: getIt<AuthRemoteDatasource>(),
      authLocalDatasource: getIt<AuthLocalDatasource>(),
    ),
  );
}

void _registerAuthUseCases() {
  getIt.registerLazySingleton<AuthLoginUseCases>(
    () => AuthLoginUseCases(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<AuthRegisterUseCases>(
    () => AuthRegisterUseCases(authRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(authRepository: getIt<AuthRepository>()),
  );
}

void _registerAuthBlocs() {
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      authLoginUseCases: getIt<AuthLoginUseCases>(),
      authRegisterUseCases: getIt<AuthRegisterUseCases>(),
      logoutUseCase: getIt<LogoutUseCase>(),
    ),
  );
}

// ==================== HOME ==================== //
void _registerHome() {
  // Data Sources
  _registerHomeDataSources();

  // Repositories
  _registerHomeRepositories();

  // Use Cases
  _registerHomeUseCases();

  // BLoCs
  _registerHomeBlocs();
}

void _registerHomeDataSources() {
  getIt.registerLazySingleton<HomeRemoteDatasource>(
    () => HomeRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
}

void _registerHomeRepositories() {
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      homeRemoteDatasource: getIt<HomeRemoteDatasource>(),
      authRepository: getIt<AuthRepository>(),
    ),
  );
}

void _registerHomeUseCases() {
  getIt.registerLazySingleton<HomeUseCases>(
    () => HomeUseCases(homeRepository: getIt<HomeRepository>()),
  );
}

void _registerHomeBlocs() {
  getIt.registerFactory<HomeBloc>(
    () => HomeBloc(homeUseCases: getIt<HomeUseCases>())
      ..add(FetchNatalSummaryEvent())
      ..add(FetchDailyGuidanceEvent())
      ..add(FetchPlanetaryHoursEvent())
      ..add(FetchLunarInfoEvent())
      ..add(FetchCosmicInsightEvent())
      ..add(LoadHomeUserEvent())
      ..add(FetchElementalInsightEvent()),
  );
}

// ==================== PERSONALIZATION ==================== //
void _registerPersonalization() {
  // Data Sources
  _registerPersonalizationDataSources();

  // Repositories
  _registerPersonalizationRepositories();

  // Use Cases
  _registerPersonalizationUseCases();

  // BLoCs
  _registerPersonalizationBlocs();
}

void _registerPersonalizationDataSources() {
  // Places
  getIt.registerLazySingleton<PlacesRemoteDatasource>(
    () => PlacesRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  // Personalization
  getIt.registerLazySingleton<PersonalizationRemoteDatasource>(
    () => PersonalizationRemoteDatasource(
      apiClient: getIt<ApiClient>(),
      googleSignIn: getIt<GoogleSignIn>(),
    ),
  );

  getIt.registerLazySingleton<PersonalizationLocalDatasource>(
    () => PersonalizationLocalDatasource(secureStorage: getIt<SecureStorage>()),
  );
}

void _registerPersonalizationRepositories() {
  // Places
  getIt.registerLazySingleton<PlacesRepository>(
    () => PlacesRepositoryImpl(
      placesRemoteDatasource: getIt<PlacesRemoteDatasource>(),
    ),
  );

  // Personalization
  getIt.registerLazySingleton<PersonalizationRepository>(
    () => PersonalizationRepositoryImpl(
      personalizationRemoteDatasource: getIt<PersonalizationRemoteDatasource>(),
      personalizationLocalDatasource: getIt<PersonalizationLocalDatasource>(),
    ),
  );
}

void _registerPersonalizationUseCases() {
  // Places
  getIt.registerLazySingleton<SearchPlacesUsecases>(
    () => SearchPlacesUsecases(placesRepository: getIt<PlacesRepository>()),
  );

  getIt.registerLazySingleton<RetrievePlaceUsecases>(
    () => RetrievePlaceUsecases(placesRepository: getIt<PlacesRepository>()),
  );

  // Personalization
  getIt.registerLazySingleton<PersonalizationUseCases>(
    () => PersonalizationUseCases(
      personalizationRepository: getIt<PersonalizationRepository>(),
      secureStorage: getIt<SecureStorage>(),
    ),
  );
}

void _registerPersonalizationBlocs() {
  // Places BLoCs
  getIt.registerFactory<SearchPlacesBloc>(
    () => SearchPlacesBloc(searchPlacesUsecases: getIt<SearchPlacesUsecases>()),
  );

  getIt.registerFactory<RetrievePlacesBloc>(
    () => RetrievePlacesBloc(
      retrievePlaceUsecases: getIt<RetrievePlaceUsecases>(),
    ),
  );

  // Personalization BLoC with parameter
  getIt.registerFactoryParam<PersonalizationBloc, int, void>(
    (totalPages, _) => PersonalizationBloc(
      totalPages: totalPages,
      personalizationUseCases: getIt<PersonalizationUseCases>(),
    ),
  );
}
