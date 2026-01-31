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
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildContent(),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text('Day at a glance', style: AppTextStyles.headingMedium),
    );
  }

  Widget _buildContent() {
    if (state.status == DailyHoroscopeStateStatus.success &&
        state.dailyHoroscopeResponseEntity != null) {
      return _buildDayAtAGlanceCards();
    }

    // Initial or unknown state
    return const SizedBox.shrink();
  }

  Widget _buildDayAtAGlanceCards() {
    final dayAtGlance = state.dailyHoroscopeResponseEntity!.dayAtAGlance;

    return Column(
      children: [
        DayAtAGlanceCard(category: 'Love', description: dayAtGlance.love),
        const SizedBox(height: 12),
        DayAtAGlanceCard(category: 'Work', description: dayAtGlance.work),
        const SizedBox(height: 12),
        DayAtAGlanceCard(category: 'Self', description: dayAtGlance.self),
      ],
    );
  }
}
