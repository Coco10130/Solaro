import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/animated_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_gradients.dart';
import '../bloc/personalization/personalization_bloc.dart';

class GoalsCard extends StatelessWidget {
  final String emoji;
  final String text;
  const GoalsCard({super.key, required this.emoji, required this.text});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonalizationBloc, PersonalizationState>(
      builder: (context, state) {
        return body(context, state);
      },
    );
  }

  Widget body(BuildContext context, PersonalizationState state) {
    final isClicked = state.selectedGoals.contains(text);
    return GestureDetector(
      onTap: () {
        context.read<PersonalizationBloc>().add(GoalToggledEvent(text));
      },
      child: AnimatedCard(
        isSelected: isClicked,
        childBuilder: (context, value) {
          return container(isClicked);
        },
      ),
    );
  }

  Widget container(bool isClicked) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(emoji),
          const SizedBox(width: 16),
          Expanded(
            child: AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              style: TextStyle(
                color: isClicked
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontSize: 14,
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: isClicked ? FontWeight.w500 : null,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: 16,
            width: 16,
            decoration: BoxDecoration(
              gradient: isClicked ? AppGradients.secondary : null,
              borderRadius: BorderRadius.circular(4),
              border: isClicked
                  ? null
                  : Border.all(color: AppColors.textSecondary),
            ),
            child: Center(
              child: AnimatedOpacity(
                duration: Duration(milliseconds: 200),
                opacity: isClicked ? 1.0 : 0.0,
                child: Icon(
                  Icons.check_rounded,
                  size: 12,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
