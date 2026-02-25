import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';

class SectionTitleQuickAdd extends StatelessWidget {
  final String title;

  const SectionTitleQuickAdd({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      delay: const Duration(milliseconds: 100),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(
          title.toUpperCase(),
          style: AppTextStyles.captionBold(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
        ),
      ),
    );
  }
}
