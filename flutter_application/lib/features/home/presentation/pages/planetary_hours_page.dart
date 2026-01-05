import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_gradients.dart';
import '../../../../core/ui/section_title.dart';
import '../../../../core/utils/time_utils.dart';
import '../../domain/entities/planetaryEntities/planetary_hours_entity.dart';
import '../bloc/home_bloc.dart';
import '../widget/about_card.dart';
import '../widget/planetary_hours_list.dart';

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
              PlanetaryHoursList(hours: hours, count: 7),

              SliverToBoxAdapter(child: const SizedBox(height: 2)),
            ],
          ),
        );
      },
    );
  }

  Widget aboutPlanetary() {
    return SliverToBoxAdapter(
      child: AboutCard(
        icon: Icons.auto_awesome,
        heading: 'What are Planetary Hours?',
        description:
            'Each hour of the day is ruled by a planet, bringing unique energies. Tap any hour to learn what activities are favored during that time.',
        color: AppColors.primary,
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
}
