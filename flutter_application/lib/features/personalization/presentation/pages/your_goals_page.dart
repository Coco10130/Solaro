import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/data/goals_data.dart';
import 'package:flutter_application/features/personalization/presentation/widget/goals.dart';
import 'package:flutter_application/shared/widget/app_background.dart';
import 'package:flutter_application/features/personalization/presentation/widget/page_header.dart';
import 'package:flutter_application/shared/widget/primary_button.dart';
import 'package:flutter_application/shared/widget/progress_bar.dart';

class YourGoalsPage extends StatelessWidget {
  const YourGoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: AppBackground(child: body(context)));
  }

  Widget body(BuildContext context) {
    return Column(
      children: [
        PageHeader(header: 'Your Goals'),
        SizedBox(height: 32),
        ProgressBar(),
        SizedBox(height: 32),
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
        const SizedBox(height: 10),
        PrimaryButton(text: 'NEXT'),
      ],
    );
  }

  Widget goals(BuildContext context, List<GoalsData> goalsList) {
    return ListView.builder(
      itemCount: goalsList.length,
      itemBuilder: (context, index) {
        final goal = goalsList[index];
        return Goals(emoji: goal.emoji, text: goal.text);
      },
    );
  }
}
