import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import 'bottom_expanded.dart';
import 'star_particle_behaviour.dart';

class SecondSlide extends StatefulWidget {
  const SecondSlide({super.key});

  @override
  State<SecondSlide> createState() => _SecondSlideState();
}

class _SecondSlideState extends State<SecondSlide>
    with TickerProviderStateMixin {
      
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: _buildTopExpanded(context)),
        const SizedBox(height: 24),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: BottomExpanded(
              icon: PhosphorIconsFill.moon,
              tag: 'DAILY READING',
              heading1: 'Guidance written',
              heading2: 'in the stars.',
              description:
                  'Receive deeply personal daily readings for your Sun, Moon, and Rising signs. Real planetary transits, real insight — every morning.',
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
      child: Container(),
    );
  }
}
