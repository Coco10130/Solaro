import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/core/ui/custom_circle_progress_indicator.dart';
import 'package:flutter_application/core/ui/section_title.dart';
import 'package:flutter_application/features/connect/presentation/widgets/heart_icon.dart';

import '../../../../config/theme/app_colors.dart';

class CompatibilityResultPage extends StatelessWidget {
  const CompatibilityResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.main,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Header(
                title: 'Compatibility Result',
                showBackButton: true,
                fontSize: 16,
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            _picture(),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            _matchResult(),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: SectionTitle(title: 'Key Insights')),
            SliverToBoxAdapter(child: const SizedBox(height: 16)),
            _keyInsights(),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _picture() {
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

  Widget _matchResult() {
    return SliverToBoxAdapter(
      child: CardBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: IntrinsicHeight(
            child: Row(
              children: [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: CustomCircleProgressIndicator(
                    percent: 0.8,
                    radius: 48,
                    lineWidth: 16,
                    fontSize: 12,
                    card: AppColors.surface,
                  ),
                ),
                const SizedBox(width: 16),
                _matchResultInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _matchResultInfo() {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Scorpio x Pisces',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'A harmonious connection with deep emotional potential and natural understanding',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'Strong Match',
              style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _keyInsights() {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _keyInsights(),
        );
      }, childCount: 4),
    );
  }

  Widget _keyInsightsCard() {
    return CardBackground(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFB7185), Color(0xFFDB2777)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Icon(Icons.favorite, color: AppColors.textPrimary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
