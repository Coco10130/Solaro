import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../report/domain/entity/natal_chart_entity.dart';
import '../../../report/presentation/widgets/chart_overview/chart_overview_widget.dart';
import 'bottom_expanded.dart';
import 'star_particle_behaviour.dart';

class FirstSlide extends StatefulWidget {
  const FirstSlide({super.key});

  @override
  State<FirstSlide> createState() => _FirstSlideState();
}

class _FirstSlideState extends State<FirstSlide> with TickerProviderStateMixin {
  final dummyPlanets = <ChartPlanetEntity>[
    ChartPlanetEntity(
      name: 'Sun',
      sign: 'Leo',
      degree: 23.5,
      dms: "23°30'",
      longitude: 143.5,
    ),
    ChartPlanetEntity(
      name: 'Moon',
      sign: 'Scorpio',
      degree: 12.2,
      dms: "12°12'",
      longitude: 222.2,
    ),
    ChartPlanetEntity(
      name: 'Mercury',
      sign: 'Virgo',
      degree: 8.7,
      dms: "8°42'",
      longitude: 158.7,
    ),
    ChartPlanetEntity(
      name: 'Venus',
      sign: 'Cancer',
      degree: 18.1,
      dms: "18°06'",
      longitude: 108.1,
    ),
    ChartPlanetEntity(
      name: 'Mars',
      sign: 'Gemini',
      degree: 27.4,
      dms: "27°24'",
      longitude: 87.4,
    ),
    ChartPlanetEntity(
      name: 'Jupiter',
      sign: 'Taurus',
      degree: 15.9,
      dms: "15°54'",
      longitude: 45.9,
    ),
    ChartPlanetEntity(
      name: 'Saturn',
      sign: 'Pisces',
      degree: 6.3,
      dms: "6°18'",
      longitude: 336.3,
    ),
    ChartPlanetEntity(
      name: 'Uranus',
      sign: 'Taurus',
      degree: 21.8,
      dms: "21°48'",
      longitude: 51.8,
    ),
    ChartPlanetEntity(
      name: 'Neptune',
      sign: 'Pisces',
      degree: 29.1,
      dms: "29°06'",
      longitude: 359.1,
    ),
    ChartPlanetEntity(
      name: 'Pluto',
      sign: 'Aquarius',
      degree: 2.5,
      dms: "2°30'",
      longitude: 302.5,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 2, child: _buildTopExpanded(context)),
        const SizedBox(height: 24),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: BottomExpanded(
              icon: PhosphorIconsFill.starFour,
              tag: 'BIRTH CHART',
              heading1: 'Your cosmic',
              heading2: 'Blueprint.',
              description:
                  'Explore your birth chart and uncover the planetary influences that shape your personality, strengths, and life path.',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopExpanded(BuildContext context) {
    return AnimatedBackground(
      vsync: this,
      behaviour: StarParticleBehaviour(
        options: ParticleOptions(
          baseColor: Theme.of(context).colorScheme.primary,
          spawnMinSpeed: 5,
          spawnMaxSpeed: 20,
          particleCount: 32,
          spawnOpacity: 0.7,
          spawnMinRadius: 1.0,
          spawnMaxRadius: 2.5,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Center(
              child: ChartOverviewWidget(
                size: MediaQuery.of(context).size.width * 0.70,
                ascendantDegree: 123.5,
                houseCusps: [
                  123.5, // 1st House (ASC)
                  153.5,
                  183.5,
                  213.5,
                  243.5,
                  273.5,
                  303.5,
                  333.5,
                  3.5,
                  33.5,
                  63.5,
                  93.5,
                ],
                planets: dummyPlanets,
                isOnboarding: true,
              ),
            ),
          ),
          Positioned(
            bottom: 24,
            child: _buildTag('Scorpio Rising', isRight: true),
          ),
          Positioned(top: 24, right: 0, child: _buildTag('Pisces Moon')),
        ],
      ),
    );
  }

  Widget _buildTag(String tag, {bool isRight = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border.all(color: Theme.of(context).cardColor),
        borderRadius: BorderRadius.only(
          bottomRight: isRight ? Radius.circular(24) : Radius.zero,
          topRight: isRight ? Radius.circular(24) : Radius.zero,
          bottomLeft: isRight ? Radius.zero : Radius.circular(24),
          topLeft: isRight ? Radius.zero : Radius.circular(24),
        ),
      ),
      child: Center(
        child: Text(tag, style: AppTextStyles.bodySemiBold(context)),
      ),
    );
  }
}
