import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:go_router/go_router.dart';

class MatchHeader extends StatelessWidget {
  const MatchHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Compatibility",
              style: AppTextStyles.headingSemiBold.copyWith(
                fontSize: 32,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Check your synergy with others",
              style: AppTextStyles.subHeadingMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: () {
            context.push('/profile');
          },
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.card,
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withValues(alpha: 0.12),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Container(
              height: 28,
              width: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red,
                image: DecorationImage(
                  image: NetworkImage(
                    "https://i.pinimg.com/736x/f4/0c/6f/f40c6f5fc070d90ee72eda4f797c6ad2.jpg",
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
