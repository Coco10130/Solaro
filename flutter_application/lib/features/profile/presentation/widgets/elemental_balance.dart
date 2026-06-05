import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../../domain/entity/elemental_balance_entity.dart';
import '../bloc/elemental_balance/elemental_balance_state.dart';
import 'chart_section_title.dart';
import 'elemental_balance_card.dart';

class ElementalBalance extends StatelessWidget {
  final ElementalBalanceState state;

  const ElementalBalance({super.key, required this.state});

  static const _elements = [
    ('Fire', Duration(milliseconds: 200)),
    ('Water', Duration(milliseconds: 300)),
    ('Air', Duration(milliseconds: 400)),
    ('Earth', Duration(milliseconds: 500)),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ChartSectionTitle(title: 'Elemental Balance', showIcon: true),
        const SizedBox(height: 16),
        switch (state.status) {
          ElementalBalanceStateStatus.loading => _buildLoading(context),
          ElementalBalanceStateStatus.error => _buildError(context),
          ElementalBalanceStateStatus.success => _buildSuccess(context),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  // ─── Loading ───────────────────────────────────────────────────────────────

  Widget _buildLoading(BuildContext context) {
    return Column(
      children: List.generate(
        4,
        (i) => Container(
          padding: const EdgeInsets.all(16),
          margin: EdgeInsets.only(bottom: i != 3 ? 16 : 0),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CustomShimmer(width: 48, height: 48, radius: 12),
                  const SizedBox(width: 16),
                  CustomShimmer(width: 48, height: 14, radius: 24),
                  const Spacer(),
                  CustomShimmer(width: 24, height: 14, radius: 24),
                ],
              ),
              const SizedBox(height: 16),
              CustomShimmer(width: double.infinity, height: 6, radius: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Error ─────────────────────────────────────────────────────────────────

  Widget _buildError(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 40,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(
            'Failed to load elemental balance',
            style: AppTextStyles.subHeadingSemiBold(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Please try again later.',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ─── Success ───────────────────────────────────────────────────────────────

  Widget _buildSuccess(BuildContext context) {
    final e =
        state.elementalBalance ??
        ElementalBalanceEntity(air: 0, earth: 0, fire: 0, water: 0);
    final values = [e.fire, e.water, e.air, e.earth];

    return Column(
      children: [
        for (int i = 0; i < _elements.length; i++) ...[
          FadeInLeft(
            delay: _elements[i].$2,
            child: ElementalBalanceCard(
              element: _elements[i].$1,
              percentages: values[i],
            ),
          ),
          if (i != _elements.length - 1) const SizedBox(height: 16),
        ],
      ],
    );
  }
}
