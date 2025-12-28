import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/config/router/app_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'config/di/dependency_injection.dart';
import 'config/theme/app_colors.dart';

final appRouter = AppRouter();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: AppColors.background),
  );

  await setup();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Solaro',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter.router,
    );
  }
}
