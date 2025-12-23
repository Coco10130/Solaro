import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/router/app_router.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final appRouter = AppRouter(getIt<SecureStorage>());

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
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: .fromSeed(seedColor: AppColors.primary),
            fontFamily: 'Poppins',
          ),
          routerConfig: appRouter.router,
        );
      },
    );
  }
}
