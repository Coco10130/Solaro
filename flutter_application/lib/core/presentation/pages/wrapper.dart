import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_horoscope/daily_horoscope_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_horoscope/daily_horoscope_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../ui/bottom_navigation_bar.dart';

class Wrapper extends StatelessWidget {
  final Widget child;

  const Wrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<DailyHoroscopeBloc>()..add(GetDailyHoroscopeEvent()),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(child: child),
        bottomNavigationBar: MyBottomNavigationBar(),
      ),
    );
  }
}
