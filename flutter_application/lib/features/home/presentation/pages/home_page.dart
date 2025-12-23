import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/di/dependency_injection.dart';
import '../bloc/home_bloc.dart';
import '../widget/header.dart';
import 'elemental_balance_page.dart';
import 'explore_page.dart';
import 'planetary_hours_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.main,
      child: BlocProvider(
        create: (context) => getIt<HomeBloc>(),
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return DefaultTabController(
              length: 3,
              child: Builder(
                builder: (context) {
                  final tabController = DefaultTabController.of(context);
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 24,
                          left: 16,
                          right: 16,
                        ),
                        child: Header(),
                      ),
                      const SizedBox(height: 24),
                      TabBar(
                        indicator: UnderlineTabIndicator(
                          borderSide: BorderSide(
                            width: 2,
                            color: AppColors.textSecondary,
                          ),
                          borderRadius: BorderRadius.circular(4),
                          insets: EdgeInsets.zero,
                        ),
                        dividerHeight: 2,
                        dividerColor: AppColors.surface,
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelStyle: TextStyle(fontFamily: 'Poppins'),
                        labelColor: AppColors.textPrimary,
                        unselectedLabelColor: AppColors.textSecondary,
                        tabs: const [
                          Tab(text: "Explore"),
                          Tab(text: 'Planetary'),
                          Tab(text: "Elements"),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          physics: const BouncingScrollPhysics(),
                          children: [
                            ExplorePage(
                              state: state,
                              tabController: tabController,
                            ),
                            PlanetaryHoursPage(),
                            ElementalBalancePage(),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
