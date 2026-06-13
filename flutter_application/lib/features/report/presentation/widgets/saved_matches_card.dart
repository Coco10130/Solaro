import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/text_util.dart';
import '../../domain/entity/saved_matches_response_entity.dart';
import '../../domain/entity/compatibility_data_entity.dart';

class SavedMatchesCard extends StatelessWidget {
  final int index;
  final int totalScore;
  final String createdAt;
  final SummaryEntity summary;
  final PersonBEntity personB;

  const SavedMatchesCard({
    super.key,
    required this.totalScore,
    required this.index,
    required this.createdAt,
    required this.summary,
    required this.personB,
  });

  @override
  Widget build(BuildContext context) {
    final zodiacPairing = summary.zodiacPairing;
    final hasValidPairing = zodiacPairing != 'Not Provided x Not Provided';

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
              backgroundImage: NetworkImage(personB.image),
              onBackgroundImageError: (_, _) {},
              child: ClipOval(
                child: Image.network(
                  personB.image,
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
                    personB.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppTextStyles.subHeadingBold(context),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hasValidPairing
                        ? '$zodiacPairing • ${createdAt.timeAgo()}'
                        : 'Compatibility Report • ${createdAt.timeAgo()}',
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
              "$totalScore%",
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
