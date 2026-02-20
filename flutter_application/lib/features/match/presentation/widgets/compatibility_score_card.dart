import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/color_util.dart';
import 'package:flutter_application/features/match/domain/entity/compatibility_data_entity.dart';

class CompatibilityScoreCard extends StatelessWidget {
  final SummaryEntity summary;

  const CompatibilityScoreCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final relationshipType = summary.relationshipType.toLowerCase();

    return _buildContainer(
      Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCompatibilityScore(context),
          const SizedBox(height: 16),
          Text(
            summary.matchLabel,
            style: AppTextStyles.headingBold(context).copyWith(
              fontStyle: FontStyle.italic,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            summary.tagline,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: Colors.white.withValues(alpha: 0.8)),
          ),
        ],
      ),
      relationshipType,
    );
  }

  Widget _buildContainer(Widget child, String relationshipType) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [
                  StringColorUtil.getRelationshipTypeColor(
                    relationshipType,
                  ).shade200,
                  StringColorUtil.getRelationshipTypeColor(
                    relationshipType,
                  ).shade400,
                  StringColorUtil.getRelationshipTypeColor(
                    relationshipType,
                  ).shade600,
                  StringColorUtil.getRelationshipTypeColor(
                    relationshipType,
                  ).shade400,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: child,
          ),
          Positioned(
            top: -24,
            right: -24,
            child: _buildContainerCirclerDecoration(),
          ),
          Positioned(
            bottom: -24,
            left: -24,
            child: _buildContainerCirclerDecoration(),
          ),
        ],
      ),
    );
  }

  Widget _buildContainerCirclerDecoration() {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white12),
    );
  }

  Widget _buildCompatibilityScore(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 12),
        shape: BoxShape.circle,
      ),
      child: Column(
        children: [
          Text(
            summary.totalScore.toString(),
            style: AppTextStyles.headingBold(
              context,
            ).copyWith(color: Colors.white, fontSize: 48, height: 0.9),
          ),
          const SizedBox(height: 4),
          Text(
            'SCORE',
            style: AppTextStyles.bodyBold(
              context,
            ).copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
