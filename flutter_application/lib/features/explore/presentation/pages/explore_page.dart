import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/scroll_animated_item.dart';
import 'package:flutter_application/features/explore/presentation/widgets/charts.dart';
import 'package:flutter_application/features/explore/presentation/widgets/deep_dives.dart';
import 'package:flutter_application/features/explore/presentation/widgets/explore_search_bar.dart';
import 'package:flutter_application/features/explore/presentation/widgets/learn_astrology.dart';
import 'package:flutter_application/features/explore/presentation/widgets/premium_forecast.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'explore_header',
              animationType: ScrollAnimationType.fadeInDown,
              child: Header(title: "Explore"),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'explore_search_bar',
              child: ExploreSearchBar(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'explore_premium_forecast',
              child: PremiumForecast(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'explore_charts',
              child: Charts(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'explore_deep_dives',
              child: DeepDives(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: ScrollAnimatedItem(
              uniqueKey: 'explore_learn_astrology',
              child: LearnAstrology(), 
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
