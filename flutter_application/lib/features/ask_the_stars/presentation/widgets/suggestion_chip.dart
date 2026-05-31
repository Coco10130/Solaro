import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';

class SuggestionChip extends StatelessWidget {
  final String question;
  final void Function(String) onSubmit;

  const SuggestionChip({
    super.key,
    required this.question,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSubmit(question),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(500),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          question,
          textAlign: TextAlign.center,
          style: AppTextStyles.captionRegular(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }
}
