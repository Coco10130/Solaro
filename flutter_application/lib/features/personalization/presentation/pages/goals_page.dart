import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/personalization/domain/entity/goals_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../widgets/personalization_header.dart';

class GoalsPage extends StatefulWidget {
  const GoalsPage({super.key});

  @override
  State<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage> {
  final List<GoalsEntity> items = const [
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

  final Set<GoalsEntity> selectedItems = {};

  @override
  Widget build(BuildContext context) {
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
        _buildGoalsList(),
        SliverToBoxAdapter(child: const SizedBox(height: 24)),
      ],
    );
  }

  Widget _buildGoalsList() {
    return SliverList.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isLast = index == items.length - 1;
        final isSelected = selectedItems.contains(item);

        return Padding(
          padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
          child: GestureDetector(
            onTap: () {
              setState(() {
                isSelected
                    ? selectedItems.remove(item)
                    : selectedItems.add(item);
              });
            },
            child: _goalsCard(item, isSelected),
          ),
        );
      },
    );
  }

  Widget _goalsCard(GoalsEntity item, bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondaryBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? AppColors.success : Colors.transparent,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(6),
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
                Text(item.interest, style: AppTextStyles.subHeadingSemiBold),
                Text(
                  item.goals,
                  style: AppTextStyles.bodyRegular.copyWith(
                    color: AppColors.textSecondary,
                  ),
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
              color: AppColors.success,
              size: 16,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
