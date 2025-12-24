import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/core/ui/section_title.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/planetary_hours_entity.dart';
import '../bloc/home_bloc.dart';
import '../widget/planetary_hours_card.dart';

class PlanetaryHoursPage extends StatelessWidget {
  final List<PlanetaryHoursEntity> hours;

  const PlanetaryHoursPage({super.key, required this.hours});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: const SizedBox(height: 24)),

              aboutPlanetary(),

              SliverToBoxAdapter(child: const SizedBox(height: 24)),

              _currentPlanetaryHour(
                hours.firstWhere(
                  (hour) => hour.isCurrent,
                  orElse: () => PlanetaryHoursEntity.fallback(),
                ),
              ),

              SliverToBoxAdapter(child: const SizedBox(height: 24)),

              SliverToBoxAdapter(child: SectionTitle(title: "Today's Hour")),
              SliverToBoxAdapter(child: const SizedBox(height: 16)),
              _planetaryHoursSection(hours),

              SliverToBoxAdapter(child: const SizedBox(height: 2)),
            ],
          ),
        );
      },
    );
  }

  Widget aboutPlanetary() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.auto_awesome, color: AppColors.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What are Planetary Hours?',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Each hour of the day is ruled by a planet, bringing unique energies. Tap any hour to learn what activities are favored during that time.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _currentPlanetaryHour(PlanetaryHoursEntity hours) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: AppGradients.primary,
        ),
        child: Row(
          children: [
            Icon(Icons.access_time, color: AppColors.textPrimary),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  TimeUtils.formatTimeRange(hours.time),
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                Text(
                  '${hours.planet} Hour',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static SliverList _planetaryHoursSection(List<PlanetaryHoursEntity> hours) {
    final visibleHours = hours.isNotEmpty
        ? hours.take(7).toList()
        : [PlanetaryHoursEntity.fallback()];

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: PlanetaryHoursCard(data: visibleHours[index]),
        ),
        childCount: visibleHours.length,
      ),
    );
  }
}
