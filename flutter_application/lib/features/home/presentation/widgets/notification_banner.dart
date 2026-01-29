import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class NotificationBanner extends StatelessWidget {
  const NotificationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(500),
          child: Image(
            image: Assets.images.transit.provider(),
            height: 32,
            width: 32,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TRANSIT', style: AppTextStyles.captionMedium),
            Text(
              'Mercury enters Pisces today',
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
        const Spacer(),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.card,
            border: Border.all(color: AppColors.borderLight),
            borderRadius: BorderRadius.circular(500),
          ),
          child: Center(
            child: Icon(
              PhosphorIcons.caretDown(PhosphorIconsStyle.regular),
              size: 16,
            ),
          ),
        ),
      ],
    );
  }
}
