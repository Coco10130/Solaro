import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/animated_item.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/home/presentation/widgets/ask_the_stars.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_affirmation_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/day_at_a_glance.dart';
import 'package:flutter_application/features/home/presentation/widgets/notification_banner.dart';
import 'package:flutter_application/features/home/presentation/widgets/todays_focus.dart';
import 'package:flutter_application/features/home/presentation/widgets/your_number_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/pages/error_screen.dart';
import '../../../../core/presentation/pages/loading_screen.dart';
import '../bloc/daily_affirmation/daily_affirmation_bloc.dart';
import '../bloc/daily_affirmation/daily_affirmation_event.dart';
import '../bloc/daily_affirmation/daily_affirmation_state.dart';
import '../bloc/daily_horoscope/daily_horoscope_bloc.dart';
import '../bloc/daily_horoscope/daily_horoscope_event.dart';
import '../bloc/daily_horoscope/daily_horoscope_state.dart';
import '../bloc/personal_number/personal_number_bloc.dart';
import '../bloc/personal_number/personal_number_event.dart';
import '../bloc/personal_number/personal_number_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonalNumberBloc, PersonalNumberState>(
      builder: (context, personalNumberState) {
        return BlocBuilder<DailyAffirmationBloc, DailyAffirmationState>(
          builder: (context, dailyAffirmationState) {
            return BlocBuilder<DailyHoroscopeBloc, DailyHoroscopeState>(
              builder: (context, dailyHoroscopeState) {
                return _buildContent(
                  context,
                  personalNumberState,
                  dailyAffirmationState,
                  dailyHoroscopeState,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    PersonalNumberState personalNumberState,
    DailyAffirmationState dailyAffirmationState,
    DailyHoroscopeState dailyHoroscopeState,
  ) {
    final isLoading =
        personalNumberState.status == PersonalNumberStateStatus.loading ||
        dailyAffirmationState.status == DailyAffirmationStateStatus.loading ||
        dailyHoroscopeState.status == DailyHoroscopeStateStatus.loading;

    final isError =
        personalNumberState.status == PersonalNumberStateStatus.error ||
        dailyAffirmationState.status == DailyAffirmationStateStatus.failure ||
        dailyHoroscopeState.status == DailyHoroscopeStateStatus.error;

    final isSuccess =
        personalNumberState.status == PersonalNumberStateStatus.success &&
        dailyAffirmationState.status == DailyAffirmationStateStatus.success &&
        dailyHoroscopeState.status == DailyHoroscopeStateStatus.success;

    if (isLoading) {
      return const LoadingScreen();
    }

    if (isError) {
      return ErrorScreen(
        errorMessage:
            "Something went wrong while loading your daily insights. Please try again.",
        onTap: () {
          context.read<DailyHoroscopeBloc>().add(GetDailyHoroscopeEvent());
          context.read<DailyAffirmationBloc>().add(GetDailyAffirmationEvent());
          context.read<PersonalNumberBloc>().add(GetPersonalNumberEvent());
        },
      );
    }

    if (!isSuccess) {
      return const SizedBox.shrink();
    }

    // Trigger animation when content is ready
    _animationController.forward(from: 0);

    return _buildBody(
      context,
      personalNumberState,
      dailyAffirmationState,
      dailyHoroscopeState,
    );
  }

  Widget _buildBody(
    BuildContext context,
    PersonalNumberState personalNumberState,
    DailyAffirmationState dailyAffirmationState,
    DailyHoroscopeState dailyHoroscopeState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<DailyHoroscopeBloc>().add(GetDailyHoroscopeEvent());
          context.read<DailyAffirmationBloc>().add(GetDailyAffirmationEvent());
          context.read<PersonalNumberBloc>().add(GetPersonalNumberEvent());
        },
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 0,
                child: const Header(title: 'Today'),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 100,
                child: TodaysFocus(state: dailyHoroscopeState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 200,
                child: const AskTheStars(),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 300,
                child: DayAtAGlance(state: dailyHoroscopeState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 400,
                child: DailyAffirmationCard(state: dailyAffirmationState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 500,
                child: YourNumberCard(state: personalNumberState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 600,
                child: Divider(
                  thickness: 1,
                  height: 1,
                  color: AppColors.borderLight,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 700,
                child: const NotificationBanner(),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}
