import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../bloc/daily_horoscope/daily_horoscope_state.dart';
import 'day_at_a_glance_card.dart';

class DayAtAGlance extends StatelessWidget {
  final DailyHoroscopeState state;

  const DayAtAGlance({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 16),
        _buildContent(context),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text('Day at a glance', style: AppTextStyles.headingMedium(context)),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (state.status == DailyHoroscopeStateStatus.success &&
        state.dailyHoroscopeResponseEntity != null) {
      return _buildDayAtAGlanceCards(context);
    }

    // Initial or unknown state
    return const SizedBox.shrink();
  }

  Widget _buildDayAtAGlanceCards(BuildContext context) {
    final dayAtGlance = state.dailyHoroscopeResponseEntity!.dayAtAGlance;

    return Column(
      children: [
        FadeInLeft(
          delay: const Duration(milliseconds: 100),
          child: DayAtAGlanceCard(
            heading: 'Love',
            category: dayAtGlance.love.heading,
            description: dayAtGlance.love.description,
          ),
        ),
        const SizedBox(height: 12),
        FadeInLeft(
          delay: const Duration(milliseconds: 250),
          child: DayAtAGlanceCard(
            heading: 'Work',
            category: dayAtGlance.work.heading,
            description: dayAtGlance.work.description,
          ),
        ),
        const SizedBox(height: 12),
        FadeInLeft(
          delay: const Duration(milliseconds: 400),
          child: DayAtAGlanceCard(
            heading: 'Self',
            category: dayAtGlance.self.heading,
            description: dayAtGlance.self.description,
          ),
        ),
      ],
    );
  }
}
