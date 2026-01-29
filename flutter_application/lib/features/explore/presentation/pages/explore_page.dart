import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/explore/presentation/widgets/charts.dart';
import 'package:flutter_application/features/explore/presentation/widgets/deep_dives.dart';
import 'package:flutter_application/features/explore/presentation/widgets/explore_search_bar.dart';
import 'package:flutter_application/features/explore/presentation/widgets/learn_astrology.dart';
import 'package:flutter_application/features/explore/presentation/widgets/premium_forecast.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: Header(title: "Explore")),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: ExploreSearchBar()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: PremiumForecast()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: Charts()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: DeepDives()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: LearnAstrology()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
