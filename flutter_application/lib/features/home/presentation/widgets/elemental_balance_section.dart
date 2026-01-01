import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/core/utils/color_utils.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_balance_entity.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_insight_entity.dart';

class ElementalBalanceSection extends StatelessWidget {
  final ElementalInsightEntity? data;

  const ElementalBalanceSection({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final insight = data ?? ElementalInsightEntity.fallback();
    final elements = insight.elements;

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionTitle(
            title: 'Elemental Balance',
            showSeeAll: true,
            onTap: () {
              final tabController = DefaultTabController.of(context);
              tabController.animateTo(2);
            },
          ),
          const SizedBox(height: 16),
          CardBackground(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ...elements.map((elementalBalance) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _elementalBalanceCard(elementalBalance),
                    );
                  }),
                  Container(
                    width: double.infinity,
                    height: 1,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    insight.insight,
                    style: AppTextStyles.bodySmall
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _elementalBalanceCard(ElementalBalanceEntity data) {
    final double progress = (data.percent / 100);
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                data.element,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '${data.percent}%',
              style: TextStyle(
                color: AppColors.textMuted,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ProgressBar(
          height: 8,
          progress: progress,
          color: ColorUtil.hexToColor(data.color),
        ),
      ],
    );
  }
}
