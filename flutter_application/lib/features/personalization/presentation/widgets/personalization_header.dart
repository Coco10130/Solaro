import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';

class PersonalizationHeader extends StatelessWidget {
  final String heading;
  final String subheading;

  const PersonalizationHeader({
    super.key,
    required this.heading,
    required this.subheading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: AppTextStyles.headingSemiBold(
            context,
          ).copyWith(fontStyle: FontStyle.italic, fontSize: 40),
        ),
        const SizedBox(height: 12),
        Text(
          subheading,
          style: AppTextStyles.bodyRegular(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
        ),
      ],
    );
  }
}
