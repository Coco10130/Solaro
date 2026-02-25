import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/text_util.dart';
import 'package:flutter_application/features/report/domain/entity/saved_matches_response_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/report_section_title.dart';
import 'package:go_router/go_router.dart';

class SaveMatches extends StatelessWidget {
  final List<SavedMatchesResponseEntity>? matches;

  const SaveMatches({super.key, required this.matches});

  @override
  Widget build(BuildContext context) {
    final limitedMatches = matches?.take(3).toList() ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context, limitedMatches),
        const SizedBox(height: 16),
        if (limitedMatches.isEmpty)
          _buildEmptyState(context)
        else
          ...List.generate(limitedMatches.length, (index) {
            final match = limitedMatches[index];
            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    context.push('/saved-match-detail', extra: match);
                  },
                  child: _buildSaveMatchesCard(context, index, match),
                ),
                if (index < limitedMatches.length - 1)
                  const SizedBox(height: 16),
              ],
            );
          }),
      ],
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

  Widget _buildSectionTitle(
    BuildContext context,
    final List<SavedMatchesResponseEntity> matches,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          ReportSectionTitle(title: 'Save Matches'),
          const Spacer(),
          Text(
            matches.isEmpty ? '' : 'See All',
            style: AppTextStyles.captionMedium(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
          ),
        ],
      ),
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
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.person, size: 30),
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
              "92%",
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
