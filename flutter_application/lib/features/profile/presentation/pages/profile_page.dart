import 'package:flutter_application/config/router/router_imports.dart';
import 'package:flutter_application/core/presentation/pages/error_screen.dart';
import 'package:flutter_application/core/presentation/pages/loading_screen.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import 'package:flutter_application/features/profile/presentation/widgets/astro_summary_cards.dart';
import 'package:flutter_application/features/profile/presentation/widgets/contact_information.dart';
import 'package:flutter_application/features/profile/presentation/widgets/focus_areas.dart';
import 'package:flutter_application/features/profile/presentation/widgets/goals_and_interest_card.dart';
import 'package:flutter_application/features/profile/presentation/widgets/personal_information_card.dart';
import 'package:flutter_application/features/profile/presentation/widgets/profile_header.dart';
import 'package:flutter_application/features/profile/presentation/widgets/saved_matches.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetCurrentUserDataBloc, GetCurrentUserDataState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Background(
          type: BackgroundType.main,
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<GetCurrentUserDataBloc>().add(GetCurrentUserEvent());
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: _builderContent(state),
            ),
          ),
        );
      },
    );
  }

  Widget _builderContent(GetCurrentUserDataState state) {
    switch (state.status) {
      case GetCurrentUserDataStateStatus.loading:
        return LoadingScreen();

      case GetCurrentUserDataStateStatus.success:
        return _successContent(state);

      case GetCurrentUserDataStateStatus.failure:
        return ErrorScreen(errorMessage: state.errorMessage ?? "Error");

      default:
        return SizedBox.shrink();
    }
  }

  Widget _successContent(GetCurrentUserDataState state) {
    final user = state.user!;
    return CustomScrollView(
      slivers: [
        ProfileHeader(state: state),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        AstroSummaryCards(),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        PersonalInformationCard(user: user),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ContactInformation(user: user),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        GoalsAndInterestCard(),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        FocusAreas(),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SavedMatches(),
      ],
    );
  }
}
