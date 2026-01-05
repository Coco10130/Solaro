import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CosmicCard extends StatelessWidget {
  final String cosmicTip;

  const CosmicCard({super.key, required this.cosmicTip});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(child: CardBackground(child: _buildBody()));
  }

  Widget _buildBody() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Positioned(
            top: -20,
            right: -100,
            child: Image(
              image: Assets.images.dailyCosmicInsights.provider(),
              fit: BoxFit.cover,
            ),
          ),
          _buildContents(),
        ],
      ),
    );
  }

  Widget _buildContents() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                PhosphorIcons.star(PhosphorIconsStyle.fill),
                color: Colors.amber,
                size: 16,
              ),
              const SizedBox(width: 12),
              Text(
                'Cosmic Tip',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(cosmicTip, style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
