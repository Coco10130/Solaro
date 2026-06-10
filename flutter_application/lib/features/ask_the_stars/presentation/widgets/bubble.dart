import 'package:flutter/material.dart';
import 'package:flutter_application/features/ask_the_stars/presentation/pages/ask_the_stars_page.dart';

import '../../../../config/theme/app_text_styles.dart';

class Bubble extends StatelessWidget {
  final ChatMessage msg;

  const Bubble({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = msg.isError
        ? Theme.of(context).colorScheme.error.withValues(alpha: 0.1)
        : msg.isUser
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).cardColor;

    final textColor = msg.isError
        ? Theme.of(context).colorScheme.error
        : msg.isUser
        ? Colors.white
        : Theme.of(context).colorScheme.onSecondary;

    final shadowColor = msg.isError
        ? Theme.of(context).colorScheme.error.withValues(alpha: 0.2)
        : msg.isUser
        ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.4)
        : Colors.black.withValues(alpha: 0.08);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: msg.isError
              ? Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.error.withValues(alpha: 0.3),
                )
              : null,
          boxShadow: !isDark
              ? [
                  BoxShadow(
                    color: shadowColor,
                    blurRadius: 12,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Text(
          msg.text,
          textAlign: msg.isUser ? TextAlign.right : TextAlign.left,
          style: AppTextStyles.bodyRegular(context).copyWith(color: textColor),
        ),
      ),
    );
  }
}
