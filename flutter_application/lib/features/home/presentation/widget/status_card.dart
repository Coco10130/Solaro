import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/shared/widget/custom_border_radius.dart';

enum StatusCardType { type1, type2 }

class StatusCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String heading;
  final String description;
  final StatusCardType type;
  const StatusCard({
    super.key,
    required this.icon,
    required this.title,
    required this.heading,
    required this.description,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBorderRadius(
      child: Container(
        height: 111,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: type == StatusCardType.type1
                      ? AppColors.textPrimary
                      : Color(0xFFFACA05),
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: TextStyle(
                    color: type == StatusCardType.type1
                        ? AppColors.textPrimary
                        : Color(0xFFFACA05),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              heading,
              style: TextStyle(
                color: type == StatusCardType.type1
                    ? AppColors.textPrimary
                    : Color(0xFFFACA05),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: type == StatusCardType.type1
                    ? AppColors.textSecondary
                    : Color(0xFFFFF7D6),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
