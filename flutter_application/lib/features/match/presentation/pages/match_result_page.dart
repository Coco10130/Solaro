import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/core/presentation/ui/snackbar.dart';
import 'package:flutter_application/features/match/presentation/widgets/cosmic_guidance.dart';
import 'package:flutter_application/features/match/presentation/widgets/key_insights.dart';
import 'package:flutter_application/features/match/presentation/widgets/share_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/back_header.dart';
import '../../../../core/presentation/ui/loading/custom_loading_indicator.dart';
import '../../domain/entity/match_response_entity.dart';
import '../bloc/match/match_bloc.dart';
import '../bloc/match/match_event.dart';
import '../bloc/match/match_state.dart';
import '../widgets/compatibility_score_card.dart';
import '../widgets/relationship_type_card.dart';

class MatchResultPage extends StatelessWidget {
  final MatchResponseEntity matchResponseEntity;

  const MatchResultPage({super.key, required this.matchResponseEntity});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocProvider(
      create: (context) => getIt<MatchBloc>(),
      child: BlocConsumer<MatchBloc, MatchState>(
        listener: (context, matchState) {
          _matchListener(context, matchState);
        },
        builder: (context, matchState) {
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle(
              statusBarColor: Theme.of(context).scaffoldBackgroundColor,
              statusBarIconBrightness: isDark
                  ? Brightness.light
                  : Brightness.dark,
              statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
            ),
            child: _buildScaffold(context, matchState),
          );
        },
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, MatchState matchState) {
    final isLoading = matchState.status == MatchStateStatus.loading;
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(top: false, child: _buildBody(context)),
          Container(
            height: MediaQuery.of(context).padding.top,
            color: Theme.of(context).scaffoldBackgroundColor,
          ),
          if (isLoading)
            Positioned(
              top: 0,
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                alignment: Alignment.center,
                color: Colors.black.withValues(alpha: 0.5),
                child: const CustomLoadingIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        clipBehavior: Clip.none,
        slivers: [
          SliverToBoxAdapter(
            child: Container(height: MediaQuery.of(context).padding.top),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: BackHeader(title: 'Match Result')),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: RelationshipTypeCard(
              summaryEntity: matchResponseEntity.compatibilityData.summary,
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
              keyInsights: matchResponseEntity.compatibilityData.keyInsights,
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
          SliverToBoxAdapter(child: _buildButton(context)),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              context.read<MatchBloc>().add(
                SaveMatchEvent(id: matchResponseEntity.id),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(500),
                color: Theme.of(context).colorScheme.surface,
                border: Border.all(color: Theme.of(context).dividerColor),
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
                    style: AppTextStyles.bodySemiBold(context),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: PrimaryButton(
            label: 'New Match',
            onTap: () {
              context.go('/match');
            },
          ),
        ),
      ],
    );
  }

  void _matchListener(BuildContext context, MatchState state) {
    if (state.status == MatchStateStatus.failure) {
      snackBar(
        context,
        state.errorMessage ?? 'An error occurred',
        type: SnackbarType.error,
      );
    } else if (state.status == MatchStateStatus.success) {
      snackBar(context, 'Match saved successfully', type: SnackbarType.success);
    }
  }
}
