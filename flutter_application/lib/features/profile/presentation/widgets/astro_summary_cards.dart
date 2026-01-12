import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class AstroSummaryCards extends StatelessWidget {
  const AstroSummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        children: [
          _card("SUN SIGN", "Scorpio"),
          const SizedBox(width: 16),
          _card("SUN SIGN", "Scorpio"),
          const SizedBox(width: 16),
          _card("SUN SIGN", "Scorpio"),
        ],
      ),
    );
  }

  Widget _card(String title, String info) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              info,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
