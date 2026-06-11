import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../config/theme/app_text_styles.dart';
import 'suggestion_chip.dart';

class AskTheStarEmptyState extends StatelessWidget {
  final void Function(String) onSubmit;
  final bool isHorizontal;

  const AskTheStarEmptyState({
    super.key,
    required this.onSubmit,
    this.isHorizontal = false,
  });

  static const _suggestions = [
    "What does my Sun sign say about me?",
    "What is my life purpose?",
    "How is my love life this year?",
    "What are my biggest strengths?",
    "What challenges should I watch for?",
    "What does my Rising sign mean?",
  ];

  @override
  Widget build(BuildContext context) {
    if (isHorizontal) {
      return SizedBox(
        height: 40,
        width: double.infinity,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: _suggestions.length,
          separatorBuilder: (_, _) => const SizedBox(width: 12),
          itemBuilder: (context, i) =>
              SuggestionChip(question: _suggestions[i], onSubmit: onSubmit),
        ),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 160),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 60),

          // Icon
          FadeInDown(
            duration: const Duration(milliseconds: 600),
            child: Icon(
              PhosphorIcons.sparkleFill,
              size: 48,
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.4),
            ),
          ),
          const SizedBox(height: 16),

          // Title
          FadeInUp(
            delay: const Duration(milliseconds: 100),
            duration: const Duration(milliseconds: 500),
            child: Text(
              'The stars are listening...',
              style: AppTextStyles.bodySemiBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ),
          const SizedBox(height: 8),

          // Subtitle
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            duration: const Duration(milliseconds: 500),
            child: Text(
              'Ask anything about your cosmic journey',
              textAlign: TextAlign.center,
              style: AppTextStyles.captionRegular(context).copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSecondary.withValues(alpha: 0.6),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // "Try asking..." label
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            duration: const Duration(milliseconds: 500),
            child: Text(
              'Try asking...',
              style: AppTextStyles.captionSemiBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ),
          const SizedBox(height: 16),

          ...List.generate(_suggestions.length, (index) {
            return FadeInUp(
              delay: Duration(milliseconds: 350 + index * 80),
              duration: const Duration(milliseconds: 400),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SuggestionChip(
                  question: _suggestions[index],
                  onSubmit: onSubmit,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
