import 'package:flutter/material.dart';
import 'package:flutter_application/features/forecast/domain/entity/metrics_entity.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/challenge.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/compatibility.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/growth_opportunity.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/main_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/header.dart';
import '../bloc/main_theme/main_theme_bloc.dart';
import '../bloc/main_theme/main_theme_state.dart';
import '../widgets/metrics.dart';

class ForecastPage extends StatelessWidget {
  const ForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MetricsEntity> items = [
      MetricsEntity(heading: "Life Path", value: "12"),
      MetricsEntity(heading: "Destiny", value: "32"),
      MetricsEntity(heading: "Soul", value: "1"),
      MetricsEntity(heading: "Personality", value: "4"),
      MetricsEntity(heading: "Maturity", value: "8"),
      MetricsEntity(heading: "Balance", value: "15"),
    ];

    return BlocConsumer<MainThemeBloc, MainThemeState>(
      listener: (context, mainThemeState) {},
      builder: (context, mainThemeState) {
        return _buildBody(items, mainThemeState);
      },
    );
  }

  Widget _buildBody(List<MetricsEntity> items, MainThemeState mainThemeState) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const Header(title: 'Daily Reading')),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: Metrics(item: items)),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: MainTheme(state: mainThemeState)),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const GrowthOpportunity()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const Challenge()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const Compatibility()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
        ],
      ),
    );
  }
}
