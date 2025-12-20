import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/custom_loading_indicator.dart';
import 'package:flutter_application/features/personalization/domain/usecases/personalization_use_cases.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/pages/create_account_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/date_of_birth_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/gender_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/interest_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/place_of_birth_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/relationship_status_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/time_of_birth_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/username_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/your_goals_confirmation_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/your_goals_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/your_goals_personalize_page.dart';
import 'package:flutter_application/features/personalization/presentation/widget/page_header.dart';
import 'package:flutter_application/core/ui/app_background.dart';
import 'package:flutter_application/core/ui/primary_button.dart';
import 'package:flutter_application/core/ui/progress_bar.dart';
import 'package:flutter_application/core/ui/snackbar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Layout extends StatelessWidget {
  const Layout({super.key});

  static final List<Widget> pages = [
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

  static final List<String> pageHeaders = [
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
      create: (context) => PersonalizationBloc(
        totalPages: pages.length,
        personalizationUseCases: getIt<PersonalizationUseCases>(),
      ),
      child: BlocConsumer<PersonalizationBloc, PersonalizationState>(
<<<<<<< HEAD
        listener: (context, state) {
          if (state.status == PersonalizationStatus.success) {
            context.go('/home');
          } else if (state.status == PersonalizationStatus.error) {
            snackBar(
              context,
              state.errorMessage ?? 'Registration failed',
              type: SnackbarType.error,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == PersonalizationStatus.loading;
=======
        listener: (context, personalizationState) {},
        builder: (context, personalizationState) {
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
          return PopScope(
            canPop: personalizationState.isFirstPage,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop && !personalizationState.isFirstPage) {
                context.read<PersonalizationBloc>().add(
                  PreviousPageRequestedEvent(),
                );
              }
            },
            child: Scaffold(
<<<<<<< HEAD
              body: Stack(
                children: [
                  AppBackground(
                    type: AppBackgroundType.personalization,
                    child: AbsorbPointer(
                      absorbing: isLoading,
                      child: body(context, state),
                    ),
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
=======
              body: AppBackground(
                type: AppBackgroundType.personalization,
                child: body(context, personalizationState),
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
              ),
            ),
          );
        },
      ),
    );
  }

<<<<<<< HEAD
  Widget body(BuildContext context, PersonalizationState state) {
    final canProceed = _canProceed(state);
    final isCreateAccountPage = state.currentPageIndex == pages.length - 1;

=======
  Widget body(BuildContext context, PersonalizationState personalizationState) {
    final canProceed = _canProceed(personalizationState);
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
    return Column(
      children: [
        PageHeader(
          header: pageHeaders[personalizationState.currentPageIndex],
          usePersonalizationNav: true,
        ),
        SizedBox(height: 32),
        ProgressBar(
          progress: personalizationState.progress,
          backgroundColor: AppColors.textPrimary,
        ),
        SizedBox(height: 32),
        Expanded(
          child: AnimatedSwitcher(
            duration: Duration(milliseconds: 300),
            child: KeyedSubtree(
              key: ValueKey(personalizationState.currentPageIndex),
              child: pages[personalizationState.currentPageIndex],
            ),
          ),
        ),
<<<<<<< HEAD
        if (!isCreateAccountPage)
          PrimaryButton(
            text: state.isLastPage ? 'FINISH' : 'NEXT',
            onPressed: () {
              if (state.isLastPage) {
                context.push('/creating-account');
              } else {
                if (canProceed) {
                  context.read<PersonalizationBloc>().add(
                    NextPageRequestedEvent(),
                  );
                } else {
                  _showValidationMessage(context, state.currentPageIndex);
                }
=======

        // personalizationState.currentPageIndex == 10
        //     ? const SizedBox.shrink()
        //     : PrimaryButton(
        //         text: personalizationState.isLastPage ? 'FINISH' : 'NEXT',
        //         onPressed: () {
        //           if (personalizationState.isLastPage) {
        //             context.read<PersonalizationBloc>().add(ShowDataEvent());
        //           } else {
        //             if (canProceed) {
        //               context.read<PersonalizationBloc>().add(
        //                 NextPageRequestedEvent(),
        //               );
        //             } else {
        //               _showValidationMessage(
        //                 context,
        //                 personalizationState.currentPageIndex,
        //               );
        //             }
        //           }
        //         },
        //       ),
        PrimaryButton(
          text: personalizationState.isLastPage ? 'FINISH' : 'NEXT',
          onPressed: () {
            if (personalizationState.isLastPage) {
              context.read<PersonalizationBloc>().add(ShowDataEvent());
            } else {
              if (canProceed) {
                context.read<PersonalizationBloc>().add(
                  NextPageRequestedEvent(),
                );
              } else {
                _showValidationMessage(
                  context,
                  personalizationState.currentPageIndex,
                );
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
              }
            },
          ),
      ],
    );
  }

  bool _canProceed(PersonalizationState state) {
    switch (state.currentPageIndex) {
      case 0:
        return state.selectedGoals.isNotEmpty;
      case 3:
        return state.dateOfBirth.isNotEmpty;
      case 4:
        return state.timeOfBirth.isNotEmpty;
      case 5:
        return state.placeOfBirth.isNotEmpty;
      case 6:
        return state.username.isNotEmpty;
      case 7:
        return state.selectedGender.isNotEmpty;
      case 8:
        return state.selectedRelationshipStatus.isNotEmpty;
      case 9:
        return state.selectedInterest.isNotEmpty;
      default:
        return true;
    }
  }

  void _showValidationMessage(BuildContext context, int pageIndex) {
    String message;

    switch (pageIndex) {
      case 0:
        message = 'Please select one goal to continue';
        break;
      case 3:
        message = 'Please put your date of birth to continue';
        break;
      case 4:
        message = 'Please put your time of birth to continue';
        break;
      case 5:
        message = 'Please put your place of birth to continue';
        break;
      case 6:
        message = 'Please put your username to continue';
        break;
      case 7:
        message = 'Please select your gender to continue';
        break;
      case 8:
        message = 'Please select your relationship status to continue';
        break;
      case 9:
        message = 'Please select your most interest in life to continue';
        break;
      default:
        message = 'Please complete this setup to continue';
    }
    snackBar(context, message, type: SnackbarType.error);
  }
}
