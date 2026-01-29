import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/home/domain/entity/day_at_a_glance_entity.dart';
import 'package:flutter_application/features/home/presentation/widgets/ask_the_stars.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_affirmation_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/notification_banner.dart';
import 'package:flutter_application/features/home/presentation/widgets/todays_focus.dart';
import 'package:flutter_application/features/home/presentation/widgets/your_number_card.dart';

import '../widgets/day_at_a_glance_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<DayAtAGlanceEntity> items = [
    DayAtAGlanceEntity(
      status: "Love",
      heading: "heading 1",
      subheading: "subheading 1",
    ),
    DayAtAGlanceEntity(
      status: "Work",
      heading: "heading 2",
      subheading: "subheading 2",
    ),
    DayAtAGlanceEntity(
      status: "Self",
      heading: "heading 3",
      subheading: "subheading 3",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const Header(title: 'Today',)),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const TodaysFocus()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const AskTheStars()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                'Day at a glance',
                style: AppTextStyles.headingMedium,
              ),
            ),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 16)),
          SliverList.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DayAtAGlanceCard(item: item),
              );
            },
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 12)),
          SliverToBoxAdapter(child: DailyAffirmationCard()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const YourNumberCard()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: Divider(
              thickness: 1,
              height: 1,
              color: AppColors.borderLight,
            ),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
          SliverToBoxAdapter(child: const NotificationBanner()),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
        ],
      ),
    );
  }
}
