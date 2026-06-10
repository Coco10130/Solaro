import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/personalization/domain/entity/goals_entity.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../widgets/personalization_header.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  static const List<GoalsEntity> items = [
    GoalsEntity(
      icon: PhosphorIconsFill.heart,
      interest: 'Love & Relationships',
      goals: "Navigate romance, compatibility, and connections",
      color: Colors.pink,
    ),
    GoalsEntity(
      icon: PhosphorIconsFill.briefcase,
      interest: 'Career & Purpose',
      goals: "Discover your calling and professional path",
      color: Colors.blue,
    ),
    GoalsEntity(
      icon: PhosphorIconsFill.leaf,
      interest: 'Personal Growth',
      goals: "Self-discovery, healing, and transformation",
      color: Colors.green,
    ),
    GoalsEntity(
      icon: PhosphorIconsFill.coins,
      interest: 'Money & Abundance',
      goals: "Financial wisdom and prosperity guidance",
      color: Colors.amber,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonalizationBloc, PersonalizationState>(
      builder: (context, state) {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: PersonalizationHeader(
                heading: "What do you\nseek guidance on?",
                subheading:
                    "Choose the life areas where you'd like cosmic insights. Select all that apply.",
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            _buildGoalsList(context, state),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
          ],
        );
      },
    );
  }

  Widget _buildGoalsList(BuildContext context, PersonalizationState state) {
    return SliverList.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isLast = index == items.length - 1;
        final isGoalSelected = state.goals.contains(item.goals);
        final isInterestSelected = state.interests.contains(item.interest);

        return Padding(
          padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
          child: GestureDetector(
            onTap: () {
              // Update both goals and interests
              context.read<PersonalizationBloc>().add(
                UpdateGoalsEvent(goals: item.goals),
              );
              context.read<PersonalizationBloc>().add(
                UpdateInterestsEvent(interests: item.interest),
              );
            },
            child: _goalsCard(
              context,
              item,
              isGoalSelected || isInterestSelected,
            ),
          ),
        );
      },
    );
  }

  Widget _goalsCard(BuildContext context, GoalsEntity item, bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected
              ? Theme.of(context).colorScheme.tertiary
              : Colors.transparent,
          width: 0.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: item.color.withValues(alpha: isSelected ? 0.2 : 0.1),
            ),
            child: Center(child: Icon(item.icon, size: 20, color: item.color)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.interest,
                  style: AppTextStyles.subHeadingSemiBold(context),
                ),
                const SizedBox(height: 4),
                Text(
                  item.goals,
                  style: AppTextStyles.bodyRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          AnimatedScale(
            scale: isSelected ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.elasticOut,
            child: Icon(
              PhosphorIconsFill.checkCircle,
              color: Theme.of(context).colorScheme.tertiary,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
