import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/core/utils/color_utils.dart';
import 'package:flutter_application/core/utils/icon_utils.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_balance_entity.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/presentation/widgets/about_card.dart';

class ElementalBalancePage extends StatelessWidget {
  final ElementalInsightEntity? insight;

  const ElementalBalancePage({super.key, required this.insight});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          _aboutElemental(),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          _elementalProfile(insight),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(child: SectionTitle(title: "Your Elements")),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          _elements(insight?.elements),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),
          _elementalInteractions(),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          _tipsForBalance(insight),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _aboutElemental() {
    return SliverToBoxAdapter(
      child: AboutCard(
        icon: Icons.info,
        heading: 'What is Elemental Balance?',
        description:
            'In astrology, your birth chart contains planets distributed across the four classical elements. The balance of these elements reveals your fundamental nature, strengths, and areas for growth. Each element represents different energies and approaches to life.',
        color: const Color(0xFF4DD4D4),
      ),
    );
  }

  Widget _elementalProfile(ElementalInsightEntity? insight) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: AppColors.primaryGradient,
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
            const SizedBox(height: 4),
            Text(
              insight?.insight ?? "Loading ...",
              style: TextStyle(
                color: AppColors.textPrimary.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _elements(List<ElementalBalanceEntity>? data) {
    final elements = data ?? [];
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final element = elements[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: CardBackground(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      _elementIcon(element),
                      const SizedBox(width: 16),
                      _elementLabel(element),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ProgressBar(
                    progress: element.percent / 100,
                    color: ColorUtil.hexToColor(element.color),
                  ),
                ],
              ),
            ),
          ),
        );
      }, childCount: elements.length),
    );
  }

  Widget _elementIcon(ElementalBalanceEntity element) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ColorUtil.hexToColor(element.color),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        IconUtils.iconElements(element.element),
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _elementLabel(ElementalBalanceEntity element) {
    return Expanded(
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
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _elementalInteractions() {
    final List<ElementalInteraction> positiveInteractions = const [
      ElementalInteraction(
        combination: 'Fire + Air',
        meaning: 'Inspiration and ideas',
      ),
      ElementalInteraction(
        combination: 'Earth + Water',
        meaning: 'Growth and nurture',
      ),
    ];

    final List<ElementalInteraction> challengingInteractions = const [
      ElementalInteraction(
        combination: 'Fire + Water',
        meaning: 'Steam and conflict',
      ),
      ElementalInteraction(
        combination: 'Earth + Air',
        meaning: 'Grounding vs freedom',
      ),
    ];

    return SliverToBoxAdapter(
      child: Column(
        children: [
          const SectionTitle(title: "Elemental Interactions"),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: _elementalInteractionsCard(
                    'Elemental Interactions',
                    positiveInteractions,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _elementalInteractionsCard(
                    'Challenging Elements',
                    challengingInteractions,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _elementalInteractionsCard(
    String heading,
    List<ElementalInteraction> interactions,
  ) => CardBackground(
    stroke: false,
    child: Padding(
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
          ...interactions.map(
            (e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                '${e.combination}: ${e.meaning}',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _tipsForBalance(ElementalInsightEntity? entity) {
    final tips = entity?.tips;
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

  Widget _tipItem(String tip) => Padding(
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
            color: AppColors.textPrimary.withValues(alpha: .8),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            tip,
            style: TextStyle(
              color: AppColors.textPrimary.withValues(alpha: .8),
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}

class ElementalInteraction {
  final String combination;
  final String meaning;

  const ElementalInteraction({
    required this.combination,
    required this.meaning,
  });
}
