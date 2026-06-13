import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/back_header.dart';
import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../../../report/presentation/widgets/saved_matches_card.dart';
import '../../domain/entity/match_history_response_entity.dart';
import '../bloc/match_history/match_history_bloc.dart';
import '../bloc/match_history/match_history_event.dart';
import '../bloc/match_history/match_history_state.dart';

class MatchesHistoryPage extends StatelessWidget {
  const MatchesHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<MatchHistoryBloc>()..add(GetMatchHistoryEvent()),
      child: BlocBuilder<MatchHistoryBloc, MatchHistoryState>(
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 24.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BackHeader(title: 'Matches History'),
                    const SizedBox(height: 16),
                    Expanded(
                      child: CustomScrollView(
                        slivers: [
                          const SliverToBoxAdapter(child: SizedBox(height: 12)),
                          _content(context, state),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _content(BuildContext context, MatchHistoryState state) {
    final matches = state.matchHistoryResponseEntity?.toList() ?? [];
    return switch (state.status) {
      MatchHistoryStateStatus.loading => _loading(context),
      MatchHistoryStateStatus.failure => _error(context),
      MatchHistoryStateStatus.success =>
        matches.isEmpty ? _empty(context) : _success(context, matches),
      _ => SliverToBoxAdapter(child: const SizedBox.shrink()),
    };
  }

  Widget _error(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                "Something went wrong",
                style: AppTextStyles.headingMedium(context),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "We couldn't load your match history right now. Please try again.",
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyRegular(
                  context,
                ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () {
                  // retry event
                },
                icon: const Icon(Icons.refresh),
                label: const Text("Try Again"),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loading(BuildContext context) {
    return SliverList.builder(
      itemCount: 12,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: index < 11 ? 16 : 0),
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Theme.of(context).cardColor,
          ),
          child: Row(
            children: [
              CustomShimmer(width: 48, height: 48, radius: 500),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomShimmer(
                      width: double.infinity,
                      height: 16,
                      radius: 500,
                    ),
                    const SizedBox(height: 8),
                    CustomShimmer(width: 150, height: 14, radius: 500),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              CustomShimmer(width: 32, height: 12, radius: 500),
            ],
          ),
        );
      },
    );
  }

  Widget _success(
    BuildContext context,
    List<MatchHistoryResponseEntity> matches,
  ) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final match = matches[index];
        return GestureDetector(
          onTap: () => context.push(
            '/saved-match-detail',
            extra: {
              'summary': match.compatibilityEntity.summary,
              'keyInsights': match.compatibilityEntity.keyInsights,
              'cosmicTips': match.compatibilityEntity.cosmicTips,
            },
          ),
          child: SavedMatchesCard(
            index: index,
            totalScore: match.compatibilityEntity.summary.totalScore,
            createdAt: match.createdAt,
            summary: match.compatibilityEntity.summary,
            personB: match.personB,
          ),
        );
      }, childCount: matches.length),
    );
  }

  Widget _empty(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.history,
                  size: 32,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "No Match History Yet",
                style: AppTextStyles.headingMedium(context),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "Your previous matches will appear here once you start connecting with people.",
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyRegular(
                  context,
                ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () {
                  // Navigate to explore page
                },
                icon: const Icon(Icons.explore_outlined),
                label: const Text("Discover Matches"),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
