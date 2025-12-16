import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/home/data/elemental_balance_data.dart';
import 'package:flutter_application/features/home/data/friends_data.dart';
import 'package:flutter_application/features/home/data/planetary_hours_data.dart';
import 'package:flutter_application/features/home/presentation/widget/birth_chart_card.dart';
import 'package:flutter_application/features/home/presentation/widget/elemental_balance_card.dart';
import 'package:flutter_application/features/home/presentation/widget/friends_card.dart';
import 'package:flutter_application/features/home/presentation/widget/planetary_hours_card.dart';
import 'package:flutter_application/features/home/presentation/widget/status_card.dart';
import 'package:flutter_application/shared/widget/app_background.dart';
import 'package:flutter_application/shared/widget/custom_border_radius.dart';
import 'package:flutter_application/shared/widget/secondary_button_background.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        type: Type.personalization,
        botPad: 0,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: header()),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'See all',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  FriendsCard(friendsList: friendsList),
                ],
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: BirthChartCard()),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: SizedBox(
                child: Row(
                  children: [
                    Expanded(
                      child: StatusCard(
                        icon: Icons.calendar_today,
                        title: 'Lunar Day',
                        heading: 'Day 7',
                        description: 'Perfect for decision making',
                        type: StatusCardType.type1,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: StatusCard(
                        icon: Icons.star,
                        title: 'Next Event',
                        heading: 'Full Moon',
                        description: 'in 8 days • Gemini',
                        type: StatusCardType.type2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: cosmicTipsForToday()),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Planetary Hours',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'View All',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 16)),
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final planetaryHours = planetaryHoursList[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: PlanetaryHoursCard(planetaryHoursData: planetaryHours),
                );
              }, childCount: planetaryHoursList.length),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 8)),
            SliverToBoxAdapter(child: dailyInsights()),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Your Elemental Balance',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'View All',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 16)),
            SliverToBoxAdapter(child: elementalBalanceContainer()),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, John Doe! ✨',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Monday, December 15, 2025',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        SecondaryButtonBackground(
          leftPad: 12,
          rightPad: 12,
          topPad: 12,
          bottomPad: 12,
          child: Icon(
            Icons.notifications_outlined,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget cosmicTipsForToday() {
    return CustomBorderRadius(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.bullseye,
                  color: Color(0xFF4EE0B8),
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  'Cosmic Tips for Today',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            cosmicTipsForTodayData(
              Icons.favorite_border_rounded,
              AppColors.success,
              'Love & Relationships',
              'Venus align favorably. Express your feelings openly to deepen connections.',
            ),
            const SizedBox(height: 16),
            cosmicTipsForTodayData(
              Icons.home_work_outlined,
              Colors.blue,
              'Career & Finance',
              'Mercury supports communication. Great day for negotiations and presentations.',
            ),
          ],
        ),
      ),
    );
  }

  Widget cosmicTipsForTodayData(
    IconData icon,
    Color color,
    String heading,
    String description,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                heading,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget dailyInsights() {
    return CustomBorderRadius(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Color(0xFFFACA05)),
                    const SizedBox(width: 6),
                    Text(
                      'Daily Cosmic Insight',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              "Mercury's alignment brings clarity to your communication. This is an excellent day for meaningful conversations and creative expression. Trust your intuition as Neptune enhances your emotional intelligence.",
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                dailyInsightsStatus('Communication'),
                const SizedBox(width: 8),
                dailyInsightsStatus('Intuition'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget dailyInsightsStatus(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
      ),
    );
  }

  Widget elementalBalanceContainer() {
    return CustomBorderRadius(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ...elementalBalanceList.map((elementalBalance) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ElementalBalanceCard(
                  elementalBalanceData: elementalBalance,
                ),
              );
            }),
            Container(
              width: double.infinity,
              height: 1,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Your chart shows strong Fire energy, balanced with Water influences. This creates a dynamic, emotionally intelligent personality.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
