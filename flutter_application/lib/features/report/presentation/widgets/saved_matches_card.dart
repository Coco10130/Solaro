import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/saved_matches_response_entity.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/text_util.dart';

class SavedMatchesCard extends StatelessWidget {
  final int index;
  final SavedMatchesResponseEntity match;

  const SavedMatchesCard({super.key, required this.index, required this.match});

  @override
  Widget build(BuildContext context) {
    final zodiacPairing = match.compatibilityData.summary.zodiacPairing;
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
                    hasValidPairing
                        ? '$zodiacPairing • ${match.createdAt.timeAgo()}'
                        : 'Compatibility Report • ${match.createdAt.timeAgo()}',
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
