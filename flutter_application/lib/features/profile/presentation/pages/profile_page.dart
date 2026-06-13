import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/profile/presentation/bloc/elemental_balance/elemental_balance_bloc.dart';
import 'package:flutter_application/features/profile/presentation/bloc/elemental_balance/elemental_balance_event.dart';
import 'package:flutter_application/features/profile/presentation/pages/aspects_tab.dart';
import 'package:flutter_application/features/profile/presentation/pages/chart_tab.dart';
import 'package:flutter_application/features/profile/presentation/pages/table_tab.dart';
import 'package:flutter_application/features/profile/presentation/widgets/profile_header.dart';
import 'package:flutter_application/features/profile/presentation/widgets/custom_tab_bar_delegate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/bloc/current_user/current_user_bloc.dart';
import '../../../auth/presentation/bloc/current_user/current_user_event.dart';
import '../../../report/presentation/bloc/ascendant/ascendant_bloc.dart';
import '../../../report/presentation/bloc/ascendant/ascendant_event.dart';
import '../../../report/presentation/bloc/natal_chart/natal_chart_event.dart';
import '../../../report/presentation/widgets/user_data_card.dart';
import '../bloc/house_placement/house_placement_bloc.dart';
import '../bloc/house_placement/house_placement_event.dart';
import '../bloc/natal_chart/natal_chart_bloc.dart';
import '../bloc/natal_chart/natal_chart_event.dart';
import '../../../report/presentation/bloc/natal_chart/natal_chart_bloc.dart'
    as report_natal_chart;

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final ScrollController _scrollController;
  bool _isTabBarPinned = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      final shouldPin = _scrollController.offset > 50;
      if (shouldPin != _isTabBarPinned) {
        setState(() => _isTabBarPinned = shouldPin);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<ElementalBalanceBloc>()..add(GetElementalBalanceEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<HousePlacementBloc>()..add(GetHousePlacementEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<NatalChartBloc>()..add(GetNatalChartResponseEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<CurrentUserBloc>()..add(GetCurrentUserEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<AscendantBloc>()..add(GetAscendantEvent()),
        ),
        BlocProvider(
          create: (context) =>
              getIt<report_natal_chart.NatalChartBloc>()..add(GetNatalChart()),
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                height: MediaQuery.of(context).padding.top,
                decoration: BoxDecoration(
                  color: _isTabBarPinned
                      ? Theme.of(context).colorScheme.surface
                      : Theme.of(context).scaffoldBackgroundColor,
                ),
              ),
              Expanded(child: _buildBody(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return NestedScrollView(
      controller: _scrollController,
      headerSliverBuilder: _buildHeaderSlivers,
      body: _buildTabBarView(),
    );
  }

  List<Widget> _buildHeaderSlivers(
    BuildContext context,
    bool innerBoxIsScrolled,
  ) {
    return [
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
      _buildProfileHeader(),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
      _buildUserDetails(),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
      _buildTabBar(),
    ];
  }

  Widget _buildProfileHeader() {
    return const SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: ProfileHeader(),
      ),
    );
  }

  Widget _buildUserDetails() {
    return SliverToBoxAdapter(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: UserDataCard(),
      ),
    );
  }

  Widget _buildTabBar() {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final isScrolled = constraints.scrollOffset > 50;
        return SliverPersistentHeader(
          pinned: true,
          delegate: CustomTabBarDelegate(
            tabController: _tabController,
            isScrolled: isScrolled,
            onTabTap: _tabController.animateTo,
          ),
        );
      },
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: _tabController,
      children: const [ChartTab(), TableTab(), AspectsTab()],
    );
  }
}
