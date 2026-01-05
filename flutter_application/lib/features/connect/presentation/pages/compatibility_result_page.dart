import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';
import 'package:flutter_application/features/connect/presentation/widgets/buttons.dart';
import 'package:flutter_application/features/connect/presentation/widgets/cosmic_card.dart';
import 'package:flutter_application/features/connect/presentation/widgets/key_highlights_section.dart';
import 'package:flutter_application/features/connect/presentation/widgets/key_insights_card.dart';
import 'package:flutter_application/features/connect/presentation/widgets/result_match.dart';
import 'package:flutter_application/features/connect/presentation/widgets/result_pictures_card.dart';
import 'package:flutter_application/features/connect/presentation/widgets/unlock_full_potential_card.dart';

class CompatibilityResultPage extends StatelessWidget {
  final CheckCompatibilityResponseEntity response;

  const CompatibilityResultPage({super.key, required this.response});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Background(
        type: BackgroundType.main,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              SliverToBoxAdapter(
                child: Header(
                  title: 'Compatibility Result',
                  showBackButton: true,
                  fontSize: 16,
                ),
              ),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              ResultPicturesCard(),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              ResultMatch(summary: response.summary),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              SliverToBoxAdapter(child: SectionTitle(title: 'Key Insights')),
              SliverToBoxAdapter(child: const SizedBox(height: 16)),
              _keyInsights(),
              SliverToBoxAdapter(child: const SizedBox(height: 8)),
              KeyHighlightsSection(keyHighlights: response.keyHighlights),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              CosmicCard(cosmicTip: response.cosmicTip),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              UnlockFullPotentialCard(),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              Buttons(),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _keyInsights() {
    final scoreList = [
      {
        'score': response.scores.loveEmotional,
        'type': KeyInsightsCardType.love,
      },
      {
        'score': response.scores.communication,
        'type': KeyInsightsCardType.communication,
      },
      {
        'score': response.scores.chemistry,
        'type': KeyInsightsCardType.chemistry,
      },
      {
        'score': response.scores.longTerm,
        'type': KeyInsightsCardType.longTermPotential,
      },
    ];
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final item = scoreList[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: KeyInsightsCard(
            scores: response.scores,
            score: item['score'] as ScoreDetailEntity,
            type: item['type'] as KeyInsightsCardType,
          ),
        );
      }, childCount: scoreList.length),
    );
  }
}
