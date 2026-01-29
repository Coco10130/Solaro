import 'package:dio/dio.dart';
import 'package:flutter_application/config/di/auth.dart';
import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  _registerCore();

  auth();
}

// ==================== CORE ==================== //
Future<void> _registerCore() async {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

  await getIt.allReady();
}
