import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/profile/presentation/pages/aspects_tab.dart';
import 'package:flutter_application/features/profile/presentation/pages/chart_tab.dart';
import 'package:flutter_application/features/profile/presentation/pages/table_tab.dart';
import 'package:flutter_application/features/profile/presentation/widgets/profile_header.dart';
import 'package:flutter_application/features/profile/presentation/widgets/custom_tab_bar_delegate.dart';

import '../widgets/user_details_edit.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _buildScaffold(context);
  }

  Widget _buildScaffold(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ProfileHeader(),
                ),
              ),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: UserDetailsEdit(),
                ),
              ),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              SliverLayoutBuilder(
                builder: (context, constraints) {
                  final scrolled = constraints.scrollOffset > 50;
                  return SliverPersistentHeader(
                    pinned: true,
                    delegate: CustomTabBarDelegate(
                      tabController: _tabController,
                      onTabTap: (index) {
                        _tabController.animateTo(index);
                      },
                      isScrolled: scrolled,
                    ),
                  );
                },
              ),
            ];
          },
          body: TabBarView(
            controller: _tabController,
            children: const [ChartTab(), TableTab(), AspectsTab()],
          ),
        ),
      ),
    );
  }
}
