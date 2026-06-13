import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/core/presentation/ui/back_header.dart';
import 'package:flutter_application/features/report/domain/entity/saved_matches_response_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/relationship_type_card.dart';
import '../../../match/presentation/widgets/share_result.dart';
import '../widgets/compatibility_score_card.dart';
import '../widgets/cosmic_guidance.dart';
import '../widgets/key_insights.dart';

class SavedMatchDetailPage extends StatelessWidget {
  final SavedMatchesResponseEntity match;

  const SavedMatchDetailPage({super.key, required this.match});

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
                  child: RelationshipTypeCard(
                    summaryEntity: match.compatibilityData.summary,
                  ),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: CompatibilityScoreCard(
                    summary: match.compatibilityData.summary,
                  ),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: KeyInsights(
                    keyInsights: match.compatibilityData.keyInsights,
                    relationshipType:
                        match.compatibilityData.summary.relationshipType,
                  ),
                ),
                sliversSpacing,
                SliverToBoxAdapter(
                  child: CosmicGuidance(
                    cosmicTip: match.compatibilityData.cosmicTips,
                  ),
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
