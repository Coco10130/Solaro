import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/pages/error_screen.dart';
import 'package:flutter_application/core/presentation/pages/loading_screen.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import 'package:flutter_application/features/profile/presentation/bloc/get_saved_compatibility/get_saved_compatibility_bloc.dart';
import 'package:flutter_application/features/profile/presentation/bloc/get_saved_compatibility/get_saved_compatibility_event.dart';
import 'package:flutter_application/features/profile/presentation/bloc/get_saved_compatibility/get_saved_compatibility_state.dart';
import 'package:flutter_application/features/profile/presentation/widgets/astro_summary_cards.dart';
import 'package:flutter_application/features/profile/presentation/widgets/contact_information.dart';
import 'package:flutter_application/features/profile/presentation/widgets/focus_areas.dart';
import 'package:flutter_application/features/profile/presentation/widgets/goals_and_interest_card.dart';
import 'package:flutter_application/features/profile/presentation/widgets/personal_information_card.dart';
import 'package:flutter_application/features/profile/presentation/widgets/profile_header.dart';
import 'package:flutter_application/features/profile/presentation/widgets/saved_matches.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/birth_chart_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<GetSavedCompatibilityBloc>()..add(GetSavedCompatibility()),
      child: BlocConsumer<GetSavedCompatibilityBloc, GetSavedCompatibilityState>(
        listener: (context, state) {
          if(state.status == GetSavedCompatibilityStateStatus.failed){
            log("FAILED IN GET SAVED COMPATIBILITY: ${state.errorMessage}");
          }
        },
        builder: (context, getSavedCompatibilityState) {
          return BlocConsumer<GetCurrentUserDataBloc, GetCurrentUserDataState>(
            listener: (context, getCurrentUserDataState) {},
            builder: (context, getCurrentUserDataState) {
              return _buildBody(
                context,
                getCurrentUserDataState,
                getSavedCompatibilityState,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    GetCurrentUserDataState getCurrentUserDataState,
    GetSavedCompatibilityState getSavedCompatibilityState,
  ) {
    return Background(
      type: BackgroundType.main,
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<GetCurrentUserDataBloc>().add(GetCurrentUserEvent());
          context.read<GetSavedCompatibilityBloc>().add(
            GetSavedCompatibility(),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: _builderContent(
            getCurrentUserDataState,
            getSavedCompatibilityState,
          ),
        ),
      ),
    );
  }

  Widget _builderContent(
    GetCurrentUserDataState getCurrentUserDataState,
    GetSavedCompatibilityState getSavedCompatibilityState,
  ) {
    switch (getCurrentUserDataState.status) {
      case GetCurrentUserDataStateStatus.loading:
        return LoadingScreen();

      case GetCurrentUserDataStateStatus.success:
        return _successContent(
          getCurrentUserDataState,
          getSavedCompatibilityState,
        );

      case GetCurrentUserDataStateStatus.failure:
        return ErrorScreen(
          errorMessage: getCurrentUserDataState.errorMessage ?? "Error",
        );

      default:
        return SizedBox.shrink();
    }
  }

  Widget _successContent(
    GetCurrentUserDataState getCurrentUserDataState,
    GetSavedCompatibilityState getSavedCompatibilityState,
  ) {
    final user = getCurrentUserDataState.user!;
    return CustomScrollView(
      slivers: [
        ProfileHeader(state: getCurrentUserDataState),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        AstroSummaryCards(),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        PersonalInformationCard(user: user),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ContactInformation(user: user),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        BirthChartCard(),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        GoalsAndInterestCard(),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        FocusAreas(),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SavedMatches(getSavedCompatibilityState: getSavedCompatibilityState),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
