import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/home/presentation/widgets/ask_the_stars.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_affirmation_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/day_at_a_glance.dart';
import 'package:flutter_application/features/home/presentation/widgets/notification_banner.dart';
import 'package:flutter_application/features/home/presentation/widgets/todays_focus.dart';
import 'package:flutter_application/features/home/presentation/widgets/your_number_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/daily_affirmation/daily_affirmation_bloc.dart';
import '../bloc/daily_affirmation/daily_affirmation_state.dart';
import '../bloc/daily_horoscope/daily_horoscope_bloc.dart';
import '../bloc/daily_horoscope/daily_horoscope_event.dart';
import '../bloc/daily_horoscope/daily_horoscope_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DailyAffirmationBloc, DailyAffirmationState>(
      listener: (context, dailyAffirmationState) {},
      builder: (context, dailyAffirmationState) {
        return BlocConsumer<DailyHoroscopeBloc, DailyHoroscopeState>(
          listener: (context, dailyHoroscopeState) {},
          builder: (context, dailyHoroscopeState) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: RefreshIndicator(
                onRefresh: () async {
                  context.read<DailyHoroscopeBloc>().add(
                    GetDailyHoroscopeEvent(),
                  );
                },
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
                      child: DayAtAGlance(state: dailyHoroscopeState),
                    ),
                    SliverToBoxAdapter(child: const SizedBox(height: 24)),
                    SliverToBoxAdapter(
                      child: DailyAffirmationCard(state: dailyAffirmationState),
                    ),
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
      },
    );
  }
}
