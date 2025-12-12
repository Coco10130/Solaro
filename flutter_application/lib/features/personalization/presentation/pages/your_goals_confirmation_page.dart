import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class YourGoalsConfirmationPage extends StatelessWidget {
  const YourGoalsConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonalizationBloc, PersonalizationState>(
      builder: (context, state) {
        return Container(child: body(context, state));
      },
    );
  }

  Widget body(BuildContext context, PersonalizationState state) {
    final selectedGoals = state.selectedGoals.toList();
    return Column(
      children: [
        Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.textMuted),
          ),
          child: Center(
            child: Text(
              'Animation',
              style: TextStyle(color: AppColors.textMuted, fontSize: 24),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Got it! We will help you:',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: selectedGoals.length,
            itemBuilder: (context, index) {
              return confirmGoals(selectedGoals, index);
            },
          ),
        ),
      ],
    );
  }

  Widget confirmGoals(List<String> selectedGoals, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) {
              return AppGradients.secondary.createShader(
                Rect.fromLTWH(0, 0, bounds.width, bounds.height),
              );
            },
            child: const Icon(
              Icons.check_rounded,
              size: 24,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            selectedGoals[index],
            style: TextStyle(color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
