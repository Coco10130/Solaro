import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/core/presentation/ui/snackbar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/presentation/ui/custom_loading_indicator.dart';
import '../../../../core/presentation/ui/primary_button.dart';
import '../../domain/entities/create_account_request_entity.dart';
import '../bloc/personalization/personalization_bloc.dart';
import '../pages/pages.dart';
import 'page_header.dart';

class PersonalizationLayout extends StatelessWidget {
  const PersonalizationLayout({super.key});

  static const List<Widget> pages = [
    YourGoalsPage(),
    YourGoalsConfirmationPage(),
    YourGoalsPersonalizePage(),
    DateOfBirthPage(),
    TimeOfBirthPage(),
    PlaceOfBirthPage(),
    UsernamePage(),
    GenderPage(),
    RelationshipStatusPage(),
    InterestPage(),
    CreateAccountPage(),
  ];

  static const List<String> pageHeaders = [
    'Your Goals',
    'Your Goals',
    'Birth Chart',
    'Date of Birth',
    'Time of Birth',
    'Place of Birth',
    'Username',
    'Gender',
    'Relationship Status',
    'Your Interest',
    'Create Account',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PersonalizationBloc>(),
      child: BlocConsumer<PersonalizationBloc, PersonalizationState>(
        listener: _handleStateChange,
        builder: (context, state) {
          return _buildScaffold(context, state);
        },
      ),
    );
  }

  void _handleStateChange(BuildContext context, PersonalizationState state) {
    if (state.status == PersonalizationStatus.success) {
      final createAccountRequestEntity = CreateAccountRequestEntity.fromState(
        state,
      );
      context.go('/creating-account', extra: createAccountRequestEntity);
    } else if (state.status == PersonalizationStatus.error) {
      snackBar(
        context,
        state.errorMessage ?? 'Registration failed',
        type: SnackbarType.error,
      );
    }
  }

  Widget _buildScaffold(BuildContext context, PersonalizationState state) {
    final isLoading = state.status == PersonalizationStatus.loading;

    return PopScope(
      canPop: state.isFirstPage,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !state.isFirstPage) {
          context.read<PersonalizationBloc>().add(PreviousPageRequestedEvent());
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

  Widget _buildBody(BuildContext context, PersonalizationState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        children: [
          PageHeader(
            header: pageHeaders[state.currentPageIndex],
            usePersonalizationNav: true,
          ),
          const SizedBox(height: 24),
          ProgressBar(
            progress: state.progress,
            backgroundColor: AppColors.card,
          ),
          const SizedBox(height: 24),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: KeyedSubtree(
                key: ValueKey(state.currentPageIndex),
                child: pages[state.currentPageIndex],
              ),
            ),
          ),
          state.isLastPage
              ? SizedBox.shrink()
              : PrimaryButton(
                  text: state.isLastPage ? 'FINISH' : 'NEXT',
                  onPressed: () => _handleButtonPress(context, state),
                ),
        ],
      ),
    );
  }

  void _handleButtonPress(BuildContext context, PersonalizationState state) {
    if (state.isLastPage) {
      final createAccountRequestEntity = CreateAccountRequestEntity.fromState(
        state,
      );
      context.push('/creating-account', extra: createAccountRequestEntity);
      return;
    }

    if (_canProceed(state)) {
      context.read<PersonalizationBloc>().add(NextPageRequestedEvent());
    } else {
      _showValidationMessage(context, state.currentPageIndex);
    }
  }

  bool _canProceed(PersonalizationState state) {
    return switch (state.currentPageIndex) {
      0 => state.selectedGoals.isNotEmpty,
      3 => state.dateOfBirth.isNotEmpty,
      4 => state.timeOfBirth.isNotEmpty,
      5 => state.placeOfBirth.isNotEmpty,
      6 => state.username.isNotEmpty,
      7 => state.selectedGender.isNotEmpty,
      8 => state.selectedRelationshipStatus.isNotEmpty,
      9 => state.selectedInterest.isNotEmpty,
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
