import 'package:flutter/material.dart';
import 'package:flutter_application/features/personalization/presentation/pages/register_account_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/presentation/ui/background.dart';
import '../../../../core/presentation/ui/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/primary_button.dart';
import '../../../../core/presentation/ui/progress_bar.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/navigation/navigation_bloc.dart';
import '../bloc/navigation/navigation_event.dart';
import '../bloc/navigation/navigation_state.dart';
import '../pages/your_goals_page.dart';
import 'personalization_header.dart';

class PersonalizationLayout extends StatelessWidget {
  const PersonalizationLayout({super.key});

  static const List<Widget> pages = [YourGoalsPage(), RegisterAccountPage()];

  static const List<String> title = ['Your Goals', 'Create Account'];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavigationBloc(),
      child: BlocConsumer<NavigationBloc, NavigationState>(
        listener: (context, state) {},
        builder: (context, state) {
          return _buildScaffold(context, state);
        },
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, NavigationState state) {
    final isLoading = state.stateStatus == NavigationStateStatus.loading;

    return PopScope(
      canPop: state.isFirstPage,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !state.isFirstPage) {
          context.read<NavigationBloc>().add(PreviousPageRequestedEvent());
        }
      },
      child: Background(
        type: BackgroundType.personalization,
        child: Stack(
          children: [
            AbsorbPointer(
              absorbing: isLoading,
              child: _buildBody(context, state),
            ),
            if (isLoading)
              Positioned.fill(
                child: Container(
                  alignment: Alignment.center,
                  color: AppColors.background.withValues(alpha: 0.5),
                  child: const CustomLoadingIndicator(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, NavigationState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        children: [
          PageHeader(
            header: title[state.currentPageIndex],
            usePersonalizationNav: true,
          ),
          const SizedBox(height: 24),
          ProgressBar(
            progress: state.progress,
            backgroundColor: AppColors.card,
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: KeyedSubtree(
                key: ValueKey(state.currentPageIndex),
                child: pages[state.currentPageIndex],
              ),
            ),
          ),
          PrimaryButton(
            text: state.isLastPage ? 'FINISH' : 'NEXT',
            onPressed: () => _handleButtonPress(context, state),
          ),
        ],
      ),
    );
  }

  void _handleButtonPress(BuildContext context, NavigationState state) {
    if (state.isLastPage) {
      snackBar(context, 'Nice', type: SnackbarType.success);
    }
    if (_canProceed(state)) {
      context.read<NavigationBloc>().add(NextPageRequestedEvent());
    } else {
      _showValidationMessage(context, state.currentPageIndex);
    }
  }

  bool _canProceed(NavigationState state) {
    return switch (state.currentPageIndex) {
      // 0 => state.selectedGoals.isNotEmpty,
      // 3 => state.dateOfBirth.isNotEmpty,
      // 4 => state.timeOfBirth.isNotEmpty,
      // 5 => state.placeOfBirth.isNotEmpty,
      // 6 => state.username.isNotEmpty,
      // 7 => state.selectedGender.isNotEmpty,
      // 8 => state.selectedRelationshipStatus.isNotEmpty,
      // 9 => state.selectedInterest.isNotEmpty,
      _ => true,
    };
  }

  void _showValidationMessage(BuildContext context, int pageIndex) {
    final message = switch (pageIndex) {
      0 => 'Please select one goal to continue',
      3 => 'Please enter your date of birth to continue',
      4 => 'Please enter your time of birth to continue',
      5 => 'Please enter your place of birth to continue',
      6 => 'Please enter your username to continue',
      7 => 'Please select your gender to continue',
      8 => 'Please select your relationship status to continue',
      9 => 'Please select your interest to continue',
      _ => 'Please complete this section to continue',
    };

    snackBar(context, message, type: SnackbarType.error);
  }
}
