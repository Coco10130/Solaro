import 'package:dio/dio.dart';
import 'package:flutter_application/config/di/forecast.dart';
import 'package:flutter_application/config/di/profile.dart';
import 'package:flutter_application/config/router/app_router.dart';
import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage.dart';

import 'auth.dart';
import 'home.dart';
import 'match.dart';
import 'personalization.dart';
import 'place.dart';
import 'report.dart';

final getIt = GetIt.instance;

Future<void> setup(AppRouter appRouter) async {
  _registerCore(appRouter);

  auth();
  place();
  personalization();

  home();
  forecast();
  profile();
  report();
  match();
}

// ==================== CORE ==================== //
Future<void> _registerCore(AppRouter appRouter) async {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(
      getIt<Dio>(),
      onTokenExpired: () {
        appRouter.logout();
      },
    ),
  );

  await getIt.allReady();
}
