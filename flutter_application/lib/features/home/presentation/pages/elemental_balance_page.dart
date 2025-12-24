import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/card_background.dart';
import 'package:flutter_application/core/ui/progress_bar.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';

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
        ],
      ),
    );
  }

  Widget aboutElemental() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info, color: AppColors.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What is Elemental Balance?',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'In astrology, your birth chart contains planets distributed across the four classical elements. The balance of these elements reveals your fundamental nature, strengths, and areas for growth. Each element represents different energies and approaches to life.',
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
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // ProgressBar(
                  //   progress: (element.percent / 100).toDouble(),
                  //   color: element.color,
                  // ),
                ],
              ),
            ),
          ),
        );
      }, childCount: elements.length),
    );
  }
}
