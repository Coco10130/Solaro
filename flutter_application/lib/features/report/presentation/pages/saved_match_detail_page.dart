import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/core/presentation/ui/back_header.dart';
import 'package:flutter_application/features/report/presentation/widgets/relationship_type_card.dart';
import '../../../match/presentation/widgets/share_result.dart';
import '../../domain/entity/compatibility_data_entity.dart';
import '../widgets/compatibility_score_card.dart';
import '../widgets/cosmic_guidance.dart';
import '../widgets/key_insights.dart';

class SavedMatchDetailPage extends StatelessWidget {
  final SummaryEntity summary;
  final KeyInsightsEntity keyInsights;
  final CosmicTipsEntity cosmicTips;

  const SavedMatchDetailPage({
    super.key,
    required this.summary,
    required this.keyInsights,
    required this.cosmicTips,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const sliversSpacing = SliverToBoxAdapter(child: SizedBox(height: 24));
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Theme.of(context).scaffoldBackgroundColor,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: CustomScrollView(
              clipBehavior: Clip.none,
              slivers: [
                _appBar(context),
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverToBoxAdapter(
                  child: RelationshipTypeCard(summaryEntity: summary),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: CompatibilityScoreCard(summary: summary),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: KeyInsights(
                    keyInsights: keyInsights,
                    relationshipType: summary.relationshipType,
                  ),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: CosmicGuidance(cosmicTip: cosmicTips),
                ),
                sliversSpacing,
                SliverToBoxAdapter(child: ShareResult()),
                sliversSpacing,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _appBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      leadingWidth: double.infinity,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      leading: BackHeader(title: 'Match Details'),
    );
  }
}
