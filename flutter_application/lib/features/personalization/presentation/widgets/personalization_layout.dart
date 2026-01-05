import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_imports.dart';
import 'package:go_router/go_router.dart';

class PersonalizationLayout extends StatelessWidget {
  const PersonalizationLayout({super.key});

  static const List<Widget> pages = [
    GoalsPage(),
    GoalConfirmationPage(),
    BirthChartPage(),
    DateOfBirthPage(),
    TimeOfBirthPage(),
    PlaceOfBirthPage(),
    UsernamePage(),
    GenderPage(),
    RelationshipStatusPage(),
    InterestPage(),
  ];

  static const List<String> title = [
    'Your Goals',
    'Your Goals',
    'Birth Chart',
    'Date of Birth',
    'Time of Birth',
    'Place of Birth',
    'Username',
    'Gender',
    'Relationship Status',
    'Interest',
  ];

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
    final isLoading = state.status == NavigationStateStatus.loading;

    return PopScope(
      canPop: state.isFirstPage,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !state.isFirstPage) {
          context.read<NavigationBloc>().add(PreviousPageRequestedEvent());
        }
      },
      child: Scaffold(
        body: Background(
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
      final request = PersonalizationEntity.fromState(state);
      context.push('/create-user-info', extra: request);
    }
    if (_canProceed(state)) {
      context.read<NavigationBloc>().add(NextPageRequestedEvent());
    } else {
      _showValidationMessage(context, state.currentPageIndex);
    }
  }

  bool _canProceed(NavigationState state) {
    return switch (state.currentPageIndex) {
      0 => state.goals.isNotEmpty,
      3 => state.dateOfBirth.isNotEmpty,
      4 => state.timeOfBirth.isNotEmpty,
      5 => state.placeOfBirth.isNotEmpty,
      6 => state.username.isNotEmpty,
      7 => state.gender.isNotEmpty,
      8 => state.relationshipStatus.isNotEmpty,
      9 => state.interests.isNotEmpty,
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
