import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/home/presentation/widgets/ask_the_stars.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_affirmation_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/notification_banner.dart';
import 'package:flutter_application/features/home/presentation/widgets/todays_focus.dart';
import 'package:flutter_application/features/home/presentation/widgets/your_number_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/daily_horoscope/daily_horoscope_bloc.dart';
import '../bloc/daily_horoscope/daily_horoscope_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DailyHoroscopeBloc, DailyHoroscopeState>(
      listener: (context, dailyHoroscopeState) {},
      builder: (context, dailyHoroscopeState) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: RefreshIndicator(
            onRefresh: () async {},
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: const SizedBox(height: 24)),
                SliverToBoxAdapter(child: const Header(title: 'Today')),
                SliverToBoxAdapter(child: const SizedBox(height: 24)),
                SliverToBoxAdapter(
                  child: TodaysFocus(state: dailyHoroscopeState),
                ),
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
                SliverToBoxAdapter(),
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
          ),
        );
      },
    );
  }
}
