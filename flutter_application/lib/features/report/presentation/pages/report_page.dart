import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/report/domain/aspects_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/ascendant_and_houses.dart';
import 'package:flutter_application/features/report/presentation/widgets/aspects.dart';
import 'package:flutter_application/features/report/presentation/widgets/calculated_points.dart';
import 'package:flutter_application/features/report/presentation/widgets/introduction.dart';
import 'package:flutter_application/features/report/presentation/widgets/planet_positions.dart';
import 'package:flutter_application/features/report/presentation/widgets/user_data_card.dart';

import '../../domain/planet_position_entity.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<AspectsEntity> aspects = [
      AspectsEntity(
        heading: "Sun Trine Moon",
        subHeading: "Harmonious • Orb 1°23'",
        status: "trine",
      ),
      AspectsEntity(
        heading: "Sun Trine Moon",
        subHeading: "Harmonious • Orb 1°23'",
        status: "trine",
      ),
      AspectsEntity(
        heading: "Sun Trine Moon",
        subHeading: "Harmonious • Orb 1°23'",
        status: "trine",
      ),
    ];

    final List<PlanetPositionEntity> items = [
      PlanetPositionEntity(
        planet: 'Sun',
        keyword: 'The Self',
        sign: "Scorpio",
        degree: "01° 24' 10\"",
      ),
      PlanetPositionEntity(
        planet: 'Moon',
        keyword: 'Emotions',
        sign: "Gemini",
        degree: "01° 24' 10\"",
      ),
      PlanetPositionEntity(
        planet: 'Mercury',
        keyword: 'Communication',
        sign: "Libra",
        degree: "18° 45' 12\"",
      ),
      PlanetPositionEntity(
        planet: 'Venus',
        keyword: 'Love',
        sign: "Scorpio",
        degree: "05° 11' 09\"",
      ),
      PlanetPositionEntity(
        planet: 'Mars',
        keyword: 'Action',
        sign: "Sagittarius",
        degree: "22° 18' 33\"",
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: Introduction()),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: PlanetPositions(items: items)),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: AscendantAndHouses()),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: Aspects(aspects: aspects)),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: CalculatedPoints()),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 143,
      collapsedHeight: 143,
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.borderLight)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Header(title: "Natal Chart Report"),
            const SizedBox(height: 16),
            UserDataCard(),
          ],
        ),
      ),
    );
  }
}
