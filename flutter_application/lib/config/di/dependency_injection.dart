import 'package:dio/dio.dart';
import 'package:flutter_application/config/di/ask_the_stars.dart';
import 'package:flutter_application/config/di/forecast.dart';
import 'package:flutter_application/config/di/profile.dart';
import 'package:flutter_application/config/router/app_router.dart';
import 'package:flutter_application/features/auth/domain/entity/user_cache_entity.dart';
import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage.dart';

import '../../objectbox.g.dart';
import 'auth.dart';
import 'home.dart';
import 'match.dart';
import 'personalization.dart';
import 'place.dart';
import 'report.dart';

final getIt = GetIt.instance;

Future<void> setup(AppRouter appRouter) async {
  await _registerCore(appRouter);

  auth();
  place();
  personalization();

  home();
  forecast();
  profile();
  report();
  match();

  askTheStars();

  await getIt.allReady();
}

// ==================== CORE ==================== //
Future<void> _registerCore(AppRouter appRouter) async {
  final store = await openStore();
  getIt.registerSingleton<Store>(store);

  getIt.registerLazySingleton<Box<UserCacheEntity>>(
    () => getIt<Store>().box<UserCacheEntity>(),
  );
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
}
