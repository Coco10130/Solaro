import 'package:dio/dio.dart';
import 'package:flutter_application/config/di/forecast.dart';
import 'package:flutter_application/config/di/profile.dart';
import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage.dart';

import 'auth.dart';
import 'home.dart';
import 'personalization.dart';
import 'place.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  _registerCore();

  auth();
  place();
  personalization();

  home();
  forecast();
  profile();
}

// ==================== CORE ==================== //
Future<void> _registerCore() async {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

  await getIt.allReady();
}
