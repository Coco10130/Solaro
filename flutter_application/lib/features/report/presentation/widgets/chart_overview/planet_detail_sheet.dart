import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/custom_shimmer.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'package:flutter_application/features/report/domain/entity/natal_planet_details_entity.dart';
import 'package:flutter_application/features/report/presentation/bloc/natal_planet_details/natal_planet_details_bloc.dart';
import 'package:flutter_application/features/report/presentation/bloc/natal_planet_details/natal_planet_details_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../bloc/natal_planet_details/natal_planet_details_state.dart';

class PlanetDetailSheet extends StatelessWidget {
  final ChartPlanetEntity planet;
  final List<double> houseCusps;

  const PlanetDetailSheet({
    super.key,
    required this.planet,
    required this.houseCusps,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (context) =>
          getIt<NatalPlanetDetailsBloc>()
            ..add(GetNatalPlanetDetails(planet: planet.name)),
      child: BlocConsumer<NatalPlanetDetailsBloc, NatalPlanetDetailsState>(
        listener: (context, state) {
          if (state.status == NatalPlanetDetailsStateStatus.failure) {
            log("NATAL PLANET DETAILS ERROR: ${state.errorMessage}");
          } else if (state.status == NatalPlanetDetailsStateStatus.success) {
            log("NATAL PLANET DETAILS SUCCESS: ${state.entity}");
          }
        },
        builder: (context, state) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 2, 24, 24),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: Theme.of(context).dividerColor),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: isDark ? 0.09 : 0.3),
                  blurRadius: 32,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: _buildContent(context, state, isDark),
          );
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    NatalPlanetDetailsState state,
    bool isDark,
  ) {
    return switch (state.status) {
      NatalPlanetDetailsStateStatus.loading => _buildLoading(context),
      NatalPlanetDetailsStateStatus.failure => _buildError(context),
      NatalPlanetDetailsStateStatus.success => _buildSuccess(
        context,
        state.entity,
        isDark,
      ),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildError(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 24),
        Icon(
          PhosphorIcons.warningCircle(PhosphorIconsStyle.regular),
          size: 56,
          color: Theme.of(context).colorScheme.error,
        ),
        const SizedBox(height: 16),

        Text(
          'Unable to Load Planet Details',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyBold(context),
        ),

        const SizedBox(height: 8),

        Text(
          'Something went wrong while fetching this planetary insight. Please try again.',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyRegular(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
        ),

        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              context.read<NatalPlanetDetailsBloc>().add(
                GetNatalPlanetDetails(planet: planet.name),
              );
            },
            child: const Text('Try Again'),
          ),
        ),
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 24),
        Row(
          children: [
            CustomShimmer(width: 56, height: 56, radius: 500),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomShimmer(width: 120, height: 20, radius: 24),
                const SizedBox(height: 8),
                Row(
                  children: [
                    CustomShimmer(width: 64, height: 20, radius: 24),
                    const SizedBox(width: 8),
                    CustomShimmer(width: 64, height: 20, radius: 24),
                  ],
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Divider(color: Theme.of(context).dividerColor),
        _buildLoadingShimmer(context),
        _buildLoadingShimmer(context),
        _buildLoadingShimmer(context),
      ],
    );
  }

  Widget _buildLoadingShimmer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        CustomShimmer(width: 120, height: 20, radius: 24),
        const SizedBox(height: 8),
        CustomShimmer(width: double.infinity, height: 20, radius: 24),
        const SizedBox(height: 8),
        CustomShimmer(width: double.infinity, height: 20, radius: 24),
        const SizedBox(height: 8),
        CustomShimmer(
          width: MediaQuery.of(context).size.width * 0.65,
          height: 20,
          radius: 24,
        ),
      ],
    );
  }

  Widget _buildSuccess(
    BuildContext context,
    NatalPlanetDetailsEntity? entity,
    bool isDark,
  ) {
    const sliversSpacing = SliverToBoxAdapter(child: SizedBox(height: 16));
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.75,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Flexible(
            child: CustomScrollView(
              shrinkWrap: true,
              slivers: [
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverLayoutBuilder(
                  builder: (BuildContext context, constraints) {
                    final scrolled = constraints.scrollOffset > 0;
                    return SliverAppBar(
                      pinned: true,
                      automaticallyImplyLeading: false,
                      backgroundColor: scrolled
                          ? Theme.of(context).scaffoldBackgroundColor
                          : Colors.transparent,
                      primary: false,
                      scrolledUnderElevation: 0,
                      expandedHeight: 77,
                      collapsedHeight: 77,
                      flexibleSpace: Column(
                        children: [
                          _buildChips(context, isDark, entity),
                          const SizedBox(height: 16,)
                        ],
                      ),
                    );
                  },
                ),
                SliverToBoxAdapter(
                  child: Divider(color: Theme.of(context).dividerColor),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: Text(
                    'What this means',
                    style: AppTextStyles.bodySemiBold(context),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
                SliverToBoxAdapter(
                  child: Text(
                    entity?.interpretations.planetMeaning ?? "",
                    style: AppTextStyles.bodyRegular(context).copyWith(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: Text(
                    'In ${entity?.sign}',
                    style: AppTextStyles.bodySemiBold(context),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
                SliverToBoxAdapter(
                  child: Text(
                    entity?.interpretations.inSign ?? "",
                    style: AppTextStyles.bodyRegular(context).copyWith(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: Text(
                    'In House ${entity?.house} - ${houseName(entity?.house ?? 0)}',
                    style: AppTextStyles.bodySemiBold(context),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
                SliverToBoxAdapter(
                  child: Text(
                    entity?.interpretations.inHouse ?? "",
                    style: AppTextStyles.bodyRegular(context).copyWith(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChips(
    BuildContext context,
    bool isDark,
    NatalPlanetDetailsEntity? entity,
  ) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: planet.color.withValues(alpha: isDark ? 0.18 : 0.12),
            shape: BoxShape.circle,
            border: Border.all(
              color: planet.color.withValues(alpha: 0.4),
              width: 1.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Text(
              planet.symbol,
              style: TextStyle(fontSize: 24, color: planet.color),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                planet.name,
                style: AppTextStyles.headingSemiBold(
                  context,
                ).copyWith(fontSize: 20),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  _Chip(
                    label: '${entity?.sign} ${entity?.degree}°',
                    color: planet.color,
                  ),
                  const SizedBox(width: 8),
                  _Chip(
                    label: 'House ${entity?.house}',
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;

  const _Chip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(500),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
