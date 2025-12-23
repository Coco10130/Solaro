import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/data/model/goals_model.dart';
import 'package:flutter_application/features/personalization/presentation/widget/goals_card.dart';

class YourGoalsPage extends StatelessWidget {
  const YourGoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body(context));
  }

  Widget body(BuildContext context) {
    return Column(
      children: [
        Text(
          'What are your goals?',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Choose as many as you like for more precise content personalization?',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        Expanded(child: goals(context, goalsList)),
      ],
    );
  }

  Widget goals(BuildContext context, List<GoalsModel> goalsList) {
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
