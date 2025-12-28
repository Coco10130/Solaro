import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';

import '../../domain/entity/goals_entity.dart';
import '../widgets/goals_card.dart';

class YourGoalsPage extends StatelessWidget {
  const YourGoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        Text('What are your goals?', style: AppTextStyles.bodyLargeBold),
        SizedBox(height: 12),
        Text(
          'Choose as many as you like for more precise content personalization?',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium,
        ),
        const SizedBox(height: 24),
        Expanded(child: goals(context, GoalsEntity.goalsList)),
      ],
    );
  }

  Widget goals(BuildContext context, List<GoalsEntity> goalsList) {
    return ListView.builder(
      itemCount: goalsList.length,
      itemBuilder: (context, index) {
        final goal = goalsList[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: GoalsCard(emoji: goal.emoji, text: goal.text),
        );
      },
    );
  }
}
