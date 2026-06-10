import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/scroll_animated_item.dart';
import 'package:flutter_application/features/home/presentation/bloc/transit/transit_bloc.dart';
import 'package:flutter_application/features/home/presentation/widgets/ask_the_stars.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_affirmation_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/day_at_a_glance.dart';
import 'package:flutter_application/features/home/presentation/widgets/notification_banner.dart';
import 'package:flutter_application/features/home/presentation/widgets/todays_focus.dart';
import 'package:flutter_application/features/home/presentation/widgets/your_number_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/daily_affirmation/daily_affirmation_bloc.dart';
import '../bloc/daily_affirmation/daily_affirmation_event.dart';
import '../bloc/daily_horoscope/daily_horoscope_bloc.dart';
import '../bloc/daily_horoscope/daily_horoscope_event.dart';
import '../bloc/personal_number/personal_number_bloc.dart';
import '../bloc/personal_number/personal_number_event.dart';
import '../bloc/transit/transit_event.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _sliversSpacing = SliverToBoxAdapter(
    child: SizedBox(height: 24),
  );

  @override
  Widget build(BuildContext context) {
    final personalNumberState = context.watch<PersonalNumberBloc>().state;
    final dailyAffirmationState = context.watch<DailyAffirmationBloc>().state;
    final dailyHoroscopeState = context.watch<DailyHoroscopeBloc>().state;
    final transitState = context.watch<TransitBloc>().state;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<DailyHoroscopeBloc>().add(GetDailyHoroscopeEvent());
          context.read<DailyAffirmationBloc>().add(GetDailyAffirmationEvent());
          context.read<PersonalNumberBloc>().add(GetPersonalNumberEvent());
          context.read<TransitBloc>().add(GetTransitEvent());
        },
        child: CustomScrollView(
          clipBehavior: Clip.none,
          slivers: [
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_header',
                animationType: ScrollAnimationType.fadeInDown,
                child: const Header(title: 'Today'),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_todays_focus',
                child: TodaysFocus(state: dailyHoroscopeState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_ask_the_stars',
                animationType: ScrollAnimationType.fadeInLeft,
                child: AskTheStars(
                  onTap: () {
                    context.push('/ask-the-stars');
                  },
                ),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_day_at_a_glance',
                child: DayAtAGlance(state: dailyHoroscopeState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_daily_affirmation',
                animationType: ScrollAnimationType.zoomIn,
                child: DailyAffirmationCard(state: dailyAffirmationState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_your_number',
                child: YourNumberCard(state: personalNumberState),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_divider',
                animationType: ScrollAnimationType.fadeIn,
                child: Divider(
                  thickness: 1,
                  height: 1,
                  color: Theme.of(context).dividerColor,
                ),
              ),
            ),
            _sliversSpacing,
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'home_notification_banner',
                animationType: ScrollAnimationType.bounceInUp,
                child: NotificationBanner(state: transitState),
              ),
            ),
            _sliversSpacing,
          ],
        ),
      ),
    );
  }
}
