import 'package:flutter_application/features/auth/domain/entity/user_cache_entity.dart';
import 'package:flutter_application/features/auth/domain/usecases/apple_register_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecases/get_auth_status_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecases/login_user_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecases/send_otp_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecases/verify_otp_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/current_user/current_user_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/login_user/login_user_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/register_user/register_user_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/send_otp/send_otp_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:objectbox/objectbox.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage.dart';
import '../../features/auth/data/datasource/local/auth_local_datasource.dart';
import '../../features/auth/data/datasource/remote/auth_remote_datasource.dart';
import '../../features/auth/data/repository/auth_repository_impl.dart';
import '../../features/auth/domain/repository/auth_repository.dart';
import '../../features/auth/domain/usecases/google_login_use_case.dart';
import '../../features/auth/domain/usecases/logout_use_case.dart';
import '../../features/auth/domain/usecases/google_register_use_case.dart';
import '../../features/auth/domain/usecases/register_use_case.dart';
import '../../features/auth/presentation/bloc/auth/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_redirect/auth_redirect_bloc.dart';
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
      userBox: getIt<Box<UserCacheEntity>>(),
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
  getIt.registerLazySingleton<GoogleRegisterUseCase>(
    () => GoogleRegisterUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<GoogleLoginUseCase>(
    () => GoogleLoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<GetAuthStatusUseCase>(
    () => GetAuthStatusUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LoginUserUseCase>(
    () => LoginUserUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<SendOtpUseCase>(
    () => SendOtpUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<VerifyOtpUseCase>(
    () => VerifyOtpUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<AppleRegisterUseCase>(
    () => AppleRegisterUseCase(getIt<AuthRepository>()),
  );
}

void _authBlocs() {
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      registerUseCase: getIt<GoogleRegisterUseCase>(),
      loginUseCase: getIt<GoogleLoginUseCase>(),
      logoutUseCase: getIt<LogoutUseCase>(),
      getCurrentUserUseCase: getIt<GetCurrentUserUseCase>(),
      appleRegisterUseCase: getIt<AppleRegisterUseCase>(),
    ),
  );

  getIt.registerFactory<CurrentUserBloc>(
    () =>
        CurrentUserBloc(getCurrentUserUseCase: getIt<GetCurrentUserUseCase>()),
  );

  getIt.registerFactory(
    () => AuthRedirectBloc(getAuthStatusUseCase: getIt<GetAuthStatusUseCase>()),
  );

  getIt.registerFactory<RegisterUserBloc>(
    () => RegisterUserBloc(registerUseCase: getIt<RegisterUseCase>()),
  );

  getIt.registerFactory<LoginUserBloc>(
    () => LoginUserBloc(
      loginUserUseCase: getIt<LoginUserUseCase>(),
      getCurrentUserUseCase: getIt<GetCurrentUserUseCase>(),
    ),
  );

  getIt.registerFactory<SendOtpBloc>(
    () => SendOtpBloc(sendOtpUseCase: getIt<SendOtpUseCase>()),
  );

  getIt.registerFactory<VerifyOtpBloc>(
    () => VerifyOtpBloc(verifyOtpUseCase: getIt<VerifyOtpUseCase>()),
  );
}
