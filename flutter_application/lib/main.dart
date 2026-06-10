import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/config/router/app_router.dart';
import 'package:flutter_application/features/settings/presentation/bloc/theme/theme_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/di/dependency_injection.dart';
import 'config/theme/app_theme.dart';
import 'features/settings/presentation/bloc/theme/theme_bloc.dart';
import 'features/settings/presentation/bloc/theme/theme_state.dart';

final appRouter = AppRouter();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setup(appRouter);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeBloc()..add(ThemeStarted()),
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          final themeMode = switch (state.themeStateMode) {
            ThemeStateMode.light => ThemeMode.light,
            ThemeStateMode.dark => ThemeMode.dark,
            ThemeStateMode.system => ThemeMode.system,
          };

          return MaterialApp.router(
            title: 'Solaro',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            debugShowCheckedModeBanner: false,
            routerConfig: appRouter.router,
            builder: (context, child) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              return AnnotatedRegion<SystemUiOverlayStyle>(
                value: SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: isDark
                      ? Brightness.light
                      : Brightness.dark,
                  statusBarBrightness: isDark
                      ? Brightness.dark
                      : Brightness.light,
                ),
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}
