import 'package:flutter/material.dart';
import 'package:flutter_application/features/ask_the_stars/presentation/pages/ask_the_stars_page.dart';

import '../../../../config/theme/app_text_styles.dart';

class Bubble extends StatelessWidget {
  final ChatMessage msg;

  const Bubble({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: msg.isUser
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: Theme.of(context).brightness == Brightness.light
              ? [
                  BoxShadow(
                    color: msg.isUser
                        ? Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.4)
                        : Colors.black.withValues(alpha: 0.08),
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
          style: AppTextStyles.bodyRegular(context).copyWith(
            color: msg.isUser
                ? Colors.white
                : Theme.of(context).colorScheme.onSecondary,
          ),
        ),
      ),
    );
  }
}
