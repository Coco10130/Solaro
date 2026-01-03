import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/connect/presentation/widgets/heart_icon.dart';

class ResultPicturesCard extends StatelessWidget {
  const ResultPicturesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _userPictures(),
          const SizedBox(width: 24),
          HeartIcon(padding: 16),
          const SizedBox(width: 24),
          _userPictures(),
        ],
      ),
    );
  }

  Widget _userPictures() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 120,
          width: 120,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.card,
            shape: BoxShape.circle,
          ),
          child: Center(child: Text('picture')),
        ),
        const SizedBox(height: 16),
        Text(
          'Name',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
