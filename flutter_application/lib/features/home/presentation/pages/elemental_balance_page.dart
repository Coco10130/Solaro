import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/card_background.dart';
import 'package:flutter_application/core/ui/progress_bar.dart';
import 'package:flutter_application/core/utils/icon_utils.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/widget/about_card.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_gradients.dart';
import '../../../../core/ui/section_title.dart';
import '../../domain/entities/elemental_balance_entity.dart';
import '../../domain/entities/elemental_insight_entity.dart';

class ElementalBalancePage extends StatelessWidget {
  final HomeState state;

  const ElementalBalancePage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final insight = state.elementalInsight ?? ElementalInsightEntity.fallback();
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          aboutElemental(),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          elementalProfile(insight),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          SliverToBoxAdapter(child: SectionTitle(title: "Your Elements")),
          SliverToBoxAdapter(child: const SizedBox(height: 16)),
          elements(insight.elements),

          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          elementalInteractions(),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          tipsForBalance(state),

          const SliverToBoxAdapter(child: SizedBox(height: 18)),
        ],
      ),
    );
  }

  Widget aboutElemental() {
    return SliverToBoxAdapter(
      child: AboutCard(
        icon: Icons.info,
        heading: 'What is Elemental Balance?',
        description:
            'In astrology, your birth chart contains planets distributed across the four classical elements. The balance of these elements reveals your fundamental nature, strengths, and areas for growth. Each element represents different energies and approaches to life.',
        color: Color(0xFF4DD4D4),
      ),
    );
  }

  Widget elementalProfile(ElementalInsightEntity insight) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: AppGradients.primary,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Elemental Profile',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            Text(
              insight.insight,
              style: TextStyle(
                color: AppColors.textPrimary.withValues(alpha: .7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget elements(List<ElementalBalanceEntity> elements) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final element = elements[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: CardBackground(
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: element.color,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          IconUtils.iconElements(element.element),
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              element.element,
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${element.percent}%',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ProgressBar(
                    progress: element.percent / 100,
                    color: element.color,
                  ),
                ],
              ),
            ),
          ),
        );
      }, childCount: elements.length),
    );
  }

  Widget elementalInteractions() {
    final List<ElementalInteraction> data = const [
      ElementalInteraction(
        combination: 'Fire + Air',
        meaning: 'Inspiration and ideas',
      ),
      ElementalInteraction(
        combination: 'Earth + Water',
        meaning: 'Growth and nurture',
      ),
    ];

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionTitle(title: "Elemental Interactions"),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: elementalInteractionsCard(
                    'Elemental Interactions',
                    data,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: elementalInteractionsCard(
                    'Challenging Elements',
                    data,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget elementalInteractionsCard(
    String heading,
    List<ElementalInteraction> interactions,
  ) {
    return CardBackground(
      stroke: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              heading,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            ...interactions.map((e) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        '${e.combination}: ${e.meaning}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget tipsForBalance(HomeState state) {
    final tips = state.elementalInsight?.tips;

    if (tips == null || tips.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tips for Balance',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            ...tips.map(_tipItem),
          ],
        ),
      ),
    );
  }

  Widget _tipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 6),
          Container(
            height: 4,
            width: 4,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: AppColors.textPrimary.withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              tip,
              style: TextStyle(
                color: AppColors.textPrimary.withValues(alpha: 0.8),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ElementalInteraction {
  final String combination;
  final String meaning;

  const ElementalInteraction({
    required this.combination,
    required this.meaning,
  });
}
