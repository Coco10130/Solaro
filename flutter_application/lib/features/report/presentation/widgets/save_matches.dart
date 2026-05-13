import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../../../../core/utils/text_util.dart';
import '../../domain/entity/saved_matches_response_entity.dart';
import '../bloc/saved_matches/saved_matches_state.dart';
import 'report_section_title.dart';

class SaveMatches extends StatelessWidget {
  final SavedMatchesState state;

  const SaveMatches({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final limitedMatches = state.matches?.take(3).toList() ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              const ReportSectionTitle(title: 'Save Matches'),
              const Spacer(),
              if (state.status == SavedMatchesStateStatus.success &&
                  limitedMatches.isNotEmpty)
                Text(
                  'See All',
                  style: AppTextStyles.captionMedium(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        switch (state.status) {
          SavedMatchesStateStatus.loading => _buildLoading(context),
          SavedMatchesStateStatus.failure => _buildError(context),
          SavedMatchesStateStatus.success =>
            limitedMatches.isEmpty
                ? _buildEmptyState(context)
                : _buildSuccess(context, limitedMatches),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    final highlight = Theme.of(context).cardColor;

    return Column(
      children: List.generate(
        3,
        (i) => Padding(
          padding: EdgeInsets.only(bottom: i != 2 ? 16 : 0),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: highlight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                CustomShimmer(width: 40, height: 40, radius: 500),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomShimmer(width: 120, height: 14, radius: 24),
                      const SizedBox(height: 6),
                      CustomShimmer(width: 160, height: 14, radius: 24),
                    ],
                  ),
                ),
                CustomShimmer(width: 36, height: 16, radius: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 40,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(
            'Failed to load saved matches',
            style: AppTextStyles.subHeadingSemiBold(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Please try again later.',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return FadeIn(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 32),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.bookmark_outline,
              size: 48,
              color: Theme.of(context).colorScheme.onSecondary,
            ),
            const SizedBox(height: 12),
            Text(
              'No Saved Matches Yet',
              style: AppTextStyles.subHeadingBold(context),
            ),
            const SizedBox(height: 4),
            Text(
              'Your saved compatibility reports\nwill appear here',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccess(
    BuildContext context,
    List<SavedMatchesResponseEntity> matches,
  ) {
    return Column(
      children: [
        for (int i = 0; i < matches.length; i++) ...[
          GestureDetector(
            onTap: () => context.push('/saved-match-detail', extra: matches[i]),
            child: _buildSaveMatchesCard(context, i, matches[i]),
          ),
          if (i < matches.length - 1) const SizedBox(height: 16),
        ],
      ],
    );
  }

  Widget _buildSaveMatchesCard(
    BuildContext context,
    int index,
    SavedMatchesResponseEntity match,
  ) {
    return FadeInLeft(
      delay: Duration(milliseconds: 100 + 100 * index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(match.personB.image),
              onBackgroundImageError: (_, _) {},
              child: ClipOval(
                child: Image.network(
                  match.personB.image,
                  errorBuilder: (_, _, _) => const Icon(Icons.person, size: 30),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    match.personB.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppTextStyles.subHeadingBold(context),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${match.compatibilityData.summary.zodiacPairing} • ${match.createdAt.timeAgo()}',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppTextStyles.bodyRegular(context).copyWith(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              "${match.compatibilityData.summary.totalScore}%",
              style: AppTextStyles.subHeadingBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.primary),
            ),
          ],
        ),
      ),
    );
  }
}
