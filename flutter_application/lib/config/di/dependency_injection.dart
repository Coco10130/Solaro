import 'package:dio/dio.dart';
import 'package:flutter_application/config/di/ask_the_stars.dart';
import 'package:flutter_application/config/di/forecast.dart';
import 'package:flutter_application/config/di/notification.dart';
import 'package:flutter_application/config/di/profile.dart';
import 'package:flutter_application/config/router/app_router.dart';
import 'package:flutter_application/features/auth/domain/entity/user_cache_entity.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage.dart';

import '../../objectbox.g.dart';
import '../env/app_env.dart';
import 'auth.dart';
import 'explore.dart';
import 'home.dart';
import 'match.dart';
import 'personalization.dart';
import 'place.dart';
import 'report.dart';
import 'settings.dart';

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
  explore();

  askTheStars();

  notification();

  settings();

  await getIt.allReady();
}

// ==================== CORE ==================== //
Future<void> _registerCore(AppRouter appRouter) async {
  // Initialize local notifications
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');

  const iosInit = DarwinInitializationSettings();

  const settings = InitializationSettings(android: androidInit, iOS: iosInit);

  await flutterLocalNotificationsPlugin.initialize(settings: settings);

  getIt.registerSingleton<FlutterLocalNotificationsPlugin>(
    flutterLocalNotificationsPlugin,
  );

  // Initialize Stripe
  Stripe.publishableKey = AppEnv.stripePublishableKey;
  await Stripe.instance.applySettings();

  // Register other core dependencies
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
