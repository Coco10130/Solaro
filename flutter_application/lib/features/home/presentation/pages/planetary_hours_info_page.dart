import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/pages/error_screen.dart';
import 'package:flutter_application/core/presentation/pages/loading_screen.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/core/utils/color_utils.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_info_entity.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_application/features/home/presentation/widgets/about_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum PlanetInfoType { pros, cons }

class PlanetaryHoursInfoPage extends StatelessWidget {
  final String planet;

  const PlanetaryHoursInfoPage({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<HomeBloc>()..add(FetchPlanetaryHoursInfoEvent(planet: planet)),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          Widget body;

          switch (state.planetaryHoursInfoStatus) {
            case HomeStateStatus.loading:
              body = LoadingScreen();
              break;

            case HomeStateStatus.success:
              final info = state.planetaryHoursInfoEntity;
              body = info == null
                  ? const Center(child: Text("No data available"))
                  : _buildContent(info);
              break;

            case HomeStateStatus.failed:
              body = ErrorScreen(errorMessage: state.errorMessage ?? "Error");
              break;

            default:
              body = const SizedBox.shrink();
          }
          return Scaffold(
            body: Background(
              type: BackgroundType.main,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<HomeBloc>().add(
                      FetchPlanetaryHoursInfoEvent(planet: planet),
                    );
                  },
                  child: body,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(PlanetaryHoursInfoEntity info) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: Header(title: planet, showBackButton: true, fontSize: 16),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: _planetCard(info)),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: _ruling(info.ruling, info.currentHourData.color2),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: _prosAndCons(info, PlanetInfoType.pros)),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: _prosAndCons(info, PlanetInfoType.cons)),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: AboutCard(
            icon: Icons.info,
            showHeading: false,
            description:
                'Planetary hours are based on ancient astrological traditions. Each hour of the day is ruled by a different planet, influencing the energy and outcomes of activities performed during that time.',
            color: Color(0xFF4DD4D4),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  Widget _planetCard(PlanetaryHoursInfoEntity info) {
    final percent = info.currentHourData.progressPercent / 100;

    return CardBackground(
      stroke: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _planetIcon(info),
                  const SizedBox(width: 16),
                  Expanded(child: _planetInfo(info)),
                  Text(
                    '${(percent * 100).round()}%',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ProgressBar(
              progress: percent,
              gradient: ColorUtil.gradient(
                info.currentHourData.color1,
                info.currentHourData.color2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _planetIcon(PlanetaryHoursInfoEntity info) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: ColorUtil.gradient(
          info.currentHourData.color1,
          info.currentHourData.color2,
        ),
      ),
      child: Center(
        child: Text(
          planet[0],
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _planetInfo(PlanetaryHoursInfoEntity info) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          info.planet,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        Text(
          TimeUtils.formatTimeRange(info.currentHourData.time),
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _ruling(RulingEntity ruling, String color) {
    return CardBackground(
      stroke: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, color: AppColors.primary),
                const SizedBox(width: 16),
                Text(
                  'Ruling',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              ruling.title,
              style: TextStyle(
                color: ColorUtil.hexToColor(color),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              ruling.description,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _prosAndCons(PlanetaryHoursInfoEntity info, PlanetInfoType type) {
    final items = type == PlanetInfoType.pros ? info.bestFor : info.avoid;

    if (items.isEmpty) return const SizedBox.shrink();
    return CardBackground(
      stroke: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.circle,
                  size: 8,
                  color: type == PlanetInfoType.pros
                      ? AppColors.success
                      : AppColors.error,
                ),
                const SizedBox(width: 16),
                Text(
                  type == PlanetInfoType.pros ? 'Best For' : 'Avoid',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: type == PlanetInfoType.pros
                          ? AppColors.success
                          : AppColors.error,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
