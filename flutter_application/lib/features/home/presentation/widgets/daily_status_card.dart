import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/features/home/domain/entity/daily_status_entity.dart';

enum StatusCardType { type1, type2 }

class DailyStatusCard extends StatelessWidget {
  final LunarInfoEntity? dailyStatusEntity;
  const DailyStatusCard({super.key, required this.dailyStatusEntity});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: StatusCard(
                icon: Icons.calendar_today,
                title: 'Lunar Day',
                heading: "Day ${dailyStatusEntity?.lunarDay.day}",
                description: dailyStatusEntity?.lunarDay.description ?? "Error",
                type: StatusCardType.type1,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: StatusCard(
                icon: Icons.star,
                title: 'Next Event',
                heading: "Day ${dailyStatusEntity?.lunarDay.day}",
                description:
                    "${dailyStatusEntity?.nextLunarEvent.daysUntilText} • ${dailyStatusEntity?.nextLunarEvent.moonSign}",
                type: StatusCardType.type2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
    return CardBackground(
      child: Container(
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
            const SizedBox(height: 16),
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
            const SizedBox(height: 4),
            SizedBox(
              width: double.infinity,
              child: Text(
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
            ),
          ],
        ),
      ),
    );
  }
}
