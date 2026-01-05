import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';

class KeyHighlightsSection extends StatelessWidget {
  final KeyHighlightsEntity keyHighlights;

  const KeyHighlightsSection({super.key, required this.keyHighlights});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionTitle(title: 'Key Highlights'),
          const SizedBox(height: 16),
          _buildKeyInsightsCard(),
        ],
      ),
    );
  }

  Widget _buildKeyInsightsCard() {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: _keyInsightsCard(
              PhosphorIcons.cellSignalFull(),
              Colors.green,
              "What works",
              keyHighlights.strengths,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _keyInsightsCard(
              PhosphorIcons.info(),
              Colors.amber,
              "Growth Ahead",
              keyHighlights.challenges,
            ),
          ),
        ],
      ),
    );
  }

  Widget _keyInsightsCard(
    IconData icon,
    Color color,
    String title,
    List<String> items,
  ) {
    return CardBackground(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: _keyInsightsBodyCard(icon, color, title, items),
      ),
    );
  }

  Widget _keyInsightsBodyCard(
    IconData icon,
    Color color,
    String title,
    List<String> items,
  ) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 4),
            Text(
              title,
              style: TextStyle(color: color, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...items.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 4,
                  width: 4,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
