import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import 'bottom_expanded.dart';
import 'constellations_field.dart';
import 'star_particle_behaviour.dart';

class ThirdSlide extends StatefulWidget {
  const ThirdSlide({super.key});

  @override
  State<ThirdSlide> createState() => _ThirdSlideState();
}

class _ThirdSlideState extends State<ThirdSlide> with TickerProviderStateMixin {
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
            child: _buildBottomExpanded(context),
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
      child: ConstellationsField3D(),
    );
  }

  Widget _buildBottomExpanded(BuildContext context) {
    return BottomExpanded(
      icon: PhosphorIconsFill.heart,
      tag: 'COMPATIBILITY',
      heading1: 'Find your',
      heading2: 'cosmic match.',
      description:
          'Compare any two charts to reveal elemental synergy, karmic bonds, and the celestial forces at work in your relationships.',
    );
  }
}
