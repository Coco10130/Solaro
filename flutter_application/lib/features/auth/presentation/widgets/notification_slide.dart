import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import 'bottom_expanded.dart';
import 'star_particle_behaviour.dart';

class NotificationSlide extends StatefulWidget {
  const NotificationSlide({super.key});

  @override
  State<NotificationSlide> createState() => _NotificationSlideState();
}

class _NotificationSlideState extends State<NotificationSlide>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 2, child: _buildTopExpanded(context)),
        const SizedBox(height: 24),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: BottomExpanded(
              icon: PhosphorIconsFill.bell,
              tag: 'NOTIFICATIONS',
              heading1: 'Never miss',
              heading2: 'an insight.',
              description:
                  'Get daily affirmations, transit updates, and personalized cosmic guidance delivered at the perfect moment.',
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
          spawnMinRadius: 1,
          spawnMaxRadius: 2.5,
        ),
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.08),
              ),
            ),

            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.12),
              ),
            ),

            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                shape: BoxShape.circle,
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Icon(
                PhosphorIconsFill.bell,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            Positioned(
              top: 70,
              right: 90,
              child: Icon(
                PhosphorIconsFill.sparkle,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            Positioned(
              bottom: 90,
              left: 80,
              child: Icon(
                PhosphorIconsFill.star,
                size: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
