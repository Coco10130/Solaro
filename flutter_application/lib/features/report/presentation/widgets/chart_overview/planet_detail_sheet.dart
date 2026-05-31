import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/chart_overview/chart_hit_tester.dart';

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
    final sign = ChartHitTester.zodiacSign(planet.longitude);
    final degrees = ChartHitTester.degreesInSign(planet.longitude);
    final house = ChartHitTester.houseNumber(planet.longitude, houseCusps);
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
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
          const SizedBox(height: 24),
          Row(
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
                          label: '$sign ${degrees.toStringAsFixed(1)}°',
                          color: planet.color,
                        ),
                        const SizedBox(width: 8),
                        _Chip(
                          label: 'House $house',
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Divider(color: Theme.of(context).dividerColor),
          const SizedBox(height: 16),

          Text('What this means', style: AppTextStyles.bodySemiBold(context)),
          const SizedBox(height: 8),
          Text(
            _planetMeaning(planet.name),
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),

          const SizedBox(height: 16),

          // In this sign
          Text('In $sign', style: AppTextStyles.bodySemiBold(context)),
          const SizedBox(height: 8),
          Text(
            _signMeaning(planet.name, sign),
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),

          const SizedBox(height: 16),

          // In this house
          Text(
            'In House $house — ${_houseName(house)}',
            style: AppTextStyles.bodySemiBold(context),
          ),
          const SizedBox(height: 8),
          Text(
            _houseMeaning(planet.name, house),
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
        ],
      ),
    );
  }

  String _planetMeaning(String name) {
    return switch (name.toLowerCase()) {
      'sun' =>
        'Your core identity, ego, and life purpose. The Sun represents who you truly are at your center — your vitality, will, and the conscious self you project into the world.',
      'moon' =>
        'Your emotional nature, instincts, and subconscious. The Moon governs your inner world, habits, and how you nurture yourself and others.',
      'mercury' =>
        'Your mind, communication style, and how you process information. Mercury shapes how you think, speak, write, and learn.',
      'venus' =>
        'Your values, aesthetics, and capacity for love. Venus rules what and who you are attracted to, how you relate in relationships, and what brings you pleasure.',
      'mars' =>
        'Your drive, ambition, and physical energy. Mars governs how you assert yourself, pursue goals, and handle conflict.',
      'jupiter' =>
        'Your capacity for growth, luck, and expansion. Jupiter shows where life blesses you and how you seek wisdom and meaning.',
      'saturn' =>
        'Your discipline, responsibilities, and life lessons. Saturn reveals the areas requiring hard work and the structures that give your life stability.',
      'uranus' =>
        'Your need for freedom, originality, and revolution. Uranus disrupts the status quo and brings sudden change and innovation.',
      'neptune' =>
        'Your spirituality, dreams, and illusions. Neptune dissolves boundaries and connects you to the collective imagination.',
      'pluto' =>
        'Your capacity for transformation and regeneration. Pluto governs deep psychological change, power, and rebirth.',
      _ =>
        'This celestial body influences a specific area of your natal chart and life experience.',
    };
  }

  String _signMeaning(String planet, String sign) {
    return 'Your $planet in $sign colors the way this planetary energy expresses itself in your life. $sign brings its unique qualities — '
        '${_signKeywords(sign)} — to how this energy manifests in your personality and experiences.';
  }

  String _signKeywords(String sign) {
    return switch (sign) {
      'Aries' => 'boldness, initiative, and pioneering spirit',
      'Taurus' => 'patience, sensuality, and groundedness',
      'Gemini' => 'curiosity, adaptability, and communication',
      'Cancer' => 'nurturing, intuition, and emotional depth',
      'Leo' => 'creativity, warmth, and self-expression',
      'Virgo' => 'precision, service, and analytical thinking',
      'Libra' => 'harmony, diplomacy, and aesthetic sense',
      'Scorpio' => 'intensity, transformation, and depth',
      'Sagittarius' => 'optimism, freedom, and philosophical thinking',
      'Capricorn' => 'ambition, discipline, and practicality',
      'Aquarius' => 'innovation, independence, and humanitarianism',
      'Pisces' => 'compassion, imagination, and spiritual sensitivity',
      _ => 'its unique energies',
    };
  }

  String _houseMeaning(String planet, int house) {
    final area = _houseArea(house);
    return 'Placed in House $house, your $planet influences the domain of $area. '
        'This is where this planetary energy will most visibly play out in the practical circumstances of your daily life.';
  }

  String _houseName(int house) {
    return switch (house) {
      1 => 'Self & Identity',
      2 => 'Values & Money',
      3 => 'Communication',
      4 => 'Home & Family',
      5 => 'Creativity & Joy',
      6 => 'Health & Routine',
      7 => 'Partnerships',
      8 => 'Transformation',
      9 => 'Philosophy & Travel',
      10 => 'Career & Reputation',
      11 => 'Friends & Community',
      12 => 'Spirituality & Hidden',
      _ => 'Life Experience',
    };
  }

  String _houseArea(int house) {
    return switch (house) {
      1 => 'your appearance, personality, and how others first perceive you',
      2 => 'your finances, possessions, and personal values',
      3 => 'your communication, siblings, and local environment',
      4 => 'your home, family roots, and private inner life',
      5 => 'your creative expression, romance, and playfulness',
      6 => 'your health habits, daily routines, and work environment',
      7 => 'your close partnerships, marriage, and open enemies',
      8 => 'shared resources, sexuality, death, and deep transformation',
      9 => 'higher learning, long-distance travel, and personal philosophy',
      10 => 'your public reputation, career, and life achievements',
      11 => 'friendships, community, hopes, and long-term aspirations',
      12 => 'hidden strengths, spirituality, isolation, and the unconscious',
      _ => 'various life experiences',
    };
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
