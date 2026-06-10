import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/color_util.dart';
import 'package:flutter_application/features/match/domain/entity/key_insights_entity.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class KeyInsights extends StatefulWidget {
  final KeyInsightsEntity keyInsights;
  final String relationshipType;

  const KeyInsights({
    super.key,
    required this.relationshipType,
    required this.keyInsights,
  });

  @override
  State<KeyInsights> createState() => _KeyInsightsState();
}

class _KeyInsightsState extends State<KeyInsights> {
  final Map<String, bool> _expandedStates = {
    'strengths': false,
    'challenges': false,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'KEY INSIGHTS',
          style: AppTextStyles.bodyBold(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
        ),
        const SizedBox(height: 16),
        _buildKeyInsightsCard(
          context,
          "strengths",
          widget.keyInsights.strengths,
        ),
        const SizedBox(height: 16),
        _buildKeyInsightsCard(
          context,
          "challenges",
          widget.keyInsights.challenges,
        ),
      ],
    );
  }

  Widget _buildKeyInsightsCard(
    BuildContext context,
    String insights,
    KeyInsightsDataEntity insightsData,
  ) {
    final isExpanded = _expandedStates[insights] ?? false;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        setState(() {
          _expandedStates[insights] = !isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: isExpanded ? 4 : 16,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isExpanded && !isDark
              ? [
                  BoxShadow(
                    color: _getInsightColor(
                      insights,
                      widget.relationshipType,
                    ).shade200.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: _buildKeyInsightsCardBody(insights, insightsData, isExpanded),
      ),
    );
  }

  Widget _buildKeyInsightsCardBody(
    String insights,
    KeyInsightsDataEntity insightsData,
    bool isExpanded,
  ) {
    final insightIconColor = _getInsightColor(
      insights,
      widget.relationshipType,
    );
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark
                    ? insightIconColor.withValues(alpha: 0.2)
                    : insightIconColor.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  _getIconData(insights),
                  color: insightIconColor.shade700,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                insightsData.title,
                style: AppTextStyles.subHeadingSemiBold(context),
              ),
            ),
            AnimatedRotation(
              duration: const Duration(milliseconds: 300),
              turns: isExpanded ? 0.25 : 0,
              child: Icon(
                PhosphorIconsRegular.caretRight,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
            ),
          ],
        ),
        _buildKeyInsightsCardBodyExpanded(insights, insightsData, isExpanded),
      ],
    );
  }

  Widget _buildKeyInsightsCardBodyExpanded(
    String insights,
    KeyInsightsDataEntity insightsData,
    bool isExpanded,
  ) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: Alignment.topCenter,
      child: isExpanded
          ? Column(
              children: [
                const SizedBox(height: 16),
                Container(
                  height: 1,
                  color: Theme.of(
                    context,
                  ).colorScheme.onTertiary.withValues(alpha: 0.1),
                ),
                const SizedBox(height: 16),
                ...insightsData.bullets.asMap().entries.map((entry) {
                  final index = entry.key;
                  final bullet = entry.value;
                  return TweenAnimationBuilder<double>(
                    duration: Duration(milliseconds: 300 + (index * 100)),
                    tween: Tween(begin: 0.0, end: isExpanded ? 1.0 : 0.0),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 10 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: _buildKeyInsightsCardBodyBullet(insights, bullet),
                  );
                }),
              ],
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildKeyInsightsCardBodyBullet(String insights, String bullet) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6, right: 12),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: _getInsightColor(
                insights,
                widget.relationshipType,
              ).shade500,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              bullet,
              style: AppTextStyles.bodyRegular(context).copyWith(
                color: Theme.of(context).colorScheme.onSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  MaterialColor _getInsightColor(String insights, String relationshipType) {
    switch (insights) {
      case "strengths":
        return Colors.green;
      case "challenges":
        return StringColorUtil.getRelationshipTypeColor(relationshipType);
      default:
        return Colors.grey;
    }
  }

  IconData _getIconData(String insights) {
    switch (insights) {
      case "strengths":
        return PhosphorIconsFill.trendUp;
      case "challenges":
        return PhosphorIconsFill.warning;
      default:
        return PhosphorIconsFill.info;
    }
  }
}
