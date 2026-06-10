import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/coming_soon_card.dart';
import 'package:flutter_application/features/match/presentation/widgets/section_title_quick_add.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class QuickAdd extends StatelessWidget {
  const QuickAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitleQuickAdd(title: 'Quick Add'),
        const SizedBox(height: 16),
        // _buildQuickAddCard(context, 0),
        // const SizedBox(height: 16),
        // _buildQuickAddCard(context, 1),
        ComingSoonCard(),
      ],
    );
  }

  Widget _buildQuickAddCard(BuildContext context, int index) {
    return FadeInLeft(
      delay: Duration(milliseconds: 100 + 100 * index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                PhosphorIconsRegular.user,
                color: Theme.of(context).colorScheme.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alex Smith',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.subHeadingSemiBold(context),
                  ),
                  Text(
                    "Scorpio Sun • Aries Moon",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.captionRegular(context),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                shape: BoxShape.circle,
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Icon(
                PhosphorIconsRegular.plus,
                color: Theme.of(context).colorScheme.onSecondary,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
