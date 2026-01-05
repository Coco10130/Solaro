import 'package:flutter_application/config/di/auth/auth.dart';
import 'package:flutter_application/config/di/connect/connect.dart';
import 'package:flutter_application/config/di/home/home.dart';
import 'package:flutter_application/config/di/personalization/personalization.dart';
import 'package:flutter_application/config/di/profile/profile.dart';
import 'package:path/path.dart' as p;

import 'di_imports.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  await _registerCore();
  await _registerObjectBox();

  auth();
  personalization();
  home();
  connect();
  profile();
}

// ==================== CORE ==================== //
Future<void> _registerCore() async {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<SecureStorage>(() => SecureStorage());
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

  await getIt.allReady();
}

// ==================== OBJECTBOX ==================== //
Future<void> _registerObjectBox() async {
  final dir = await getApplicationDocumentsDirectory();
  final store = await openStore(directory: p.join(dir.path, 'objectbox'));

  getIt.registerSingleton<Store>(store);
  getIt.registerSingleton<Box<UserObjectBox>>(store.box<UserObjectBox>());
}
