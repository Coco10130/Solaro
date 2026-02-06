import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/match/presentation/widgets/cosmic_guidance.dart';
import 'package:flutter_application/features/match/presentation/widgets/key_insights.dart';
import 'package:flutter_application/features/match/presentation/widgets/share_result.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/back_header.dart';
import '../../domain/entity/match_response_entity.dart';
import '../widgets/compatibility_score_card.dart';
import '../widgets/relationship_type_card.dart';

class MatchResultPage extends StatelessWidget {
  final MatchResponseEntity matchResponseEntity;

  const MatchResultPage({super.key, required this.matchResponseEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(child: BackHeader(title: 'Match Result')),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: RelationshipTypeCard(
                  relationshipType: matchResponseEntity
                      .compatibilityData
                      .summary
                      .relationshipType,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: CompatibilityScoreCard(
                  summary: matchResponseEntity.compatibilityData.summary,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: KeyInsights(
                  relationshipType: matchResponseEntity
                      .compatibilityData
                      .summary
                      .relationshipType,
                  keyInsights:
                      matchResponseEntity.compatibilityData.keyInsights,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: CosmicGuidance(
                  cosmicTip: matchResponseEntity.compatibilityData.cosmicTip,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              const SliverToBoxAdapter(child: ShareResult()),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverToBoxAdapter(child: _buildButton()),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(500),
                color: AppColors.secondaryBackground,
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(PhosphorIconsRegular.bookmark, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Save Match',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySemiBold,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: PrimaryButton(label: 'New Match', onTap: () {}),
        ),
      ],
    );
  }
}
