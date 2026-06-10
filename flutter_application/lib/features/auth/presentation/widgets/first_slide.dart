import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import 'bottom_expanded.dart';
import 'star_particle_behaviour.dart';

class FirstSlide extends StatefulWidget {
  const FirstSlide({super.key});

  @override
  State<FirstSlide> createState() => _FirstSlideState();
}

class _FirstSlideState extends State<FirstSlide> with TickerProviderStateMixin {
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
              icon: PhosphorIconsFill.starFour,
              tag: 'NATAL CHART',
              heading1: 'Your cosmos,',
              heading2: 'uniquely yours.',
              description:
                  'Enter your birth details and Solaro reveals your complete natal chart — planets, houses, and aspects mapped with precision.',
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
