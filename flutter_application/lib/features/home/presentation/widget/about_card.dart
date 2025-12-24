import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

class AboutCard extends StatelessWidget {
  final IconData icon;
  final String? heading;
  final String description;
  final Color color;
  final bool showHeading;

  const AboutCard({
    super.key,
    required this.icon,
    this.heading,
    required this.description,
    required this.color,
    this.showHeading = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                showHeading
                    ? Text(
                        heading ?? "",
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : SizedBox.shrink(),
                SizedBox(height: showHeading ? 4 : 0),
                Text(
                  description,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
