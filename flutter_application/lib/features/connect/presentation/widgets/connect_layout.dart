import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/core/ui/primary_button.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_date_of_birth_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_name_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_picture_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_place_of_birth_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_time_of_birth_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/pages_navigation/pages_navigation_bloc.dart';
import '../bloc/pages_navigation/pages_navigation_event.dart';
import '../bloc/pages_navigation/pages_navigation_state.dart';

class ConnectLayout extends StatelessWidget {
  const ConnectLayout({super.key});

  static const List<Widget> pages = [
    AddPicturePage(),
    AddNamePage(),
    AddDateOfBirthPage(),
    AddTimeOfBirthPage(),
    AddPlaceOfBirthPage(),
  ];

  static const List<String> pageHeaders = [
    'Picture',
    'Name',
    'Date of Birth',
    'Time of Birth',
    'Place of Birth',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PagesNavigationBloc(),
      child: BlocConsumer<PagesNavigationBloc, PagesNavigationState>(
        listener: (context, state) {},
        builder: (context, state) {
          return PopScope(
            canPop: state.isFirstPage,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop && !state.isFirstPage) {
                context.read<PagesNavigationBloc>().add(
                  PreviousPageRequestedEvent(),
                );
              }
            },
            child: Background(
              type: BackgroundType.secondary,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: _body(context, state),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _body(BuildContext context, PagesNavigationState state) {
    return Column(
      children: [
        Header(
          title: pageHeaders[state.currentPageIndex],
          showBackButton: true,
          fontSize: 16,
        ),
        const SizedBox(height: 24),
        ProgressBar(progress: state.progress),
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
        const SizedBox(height: 24),
        PrimaryButton(
          text: state.isLastPage ? 'FINISH' : 'NEXT',
          onPressed: () => _handleButtonPress(context, state),
        ),
      ],
    );
  }

  void _handleButtonPress(BuildContext context, PagesNavigationState state) {
    if (state.isLastPage) {
      context.go('/connect');
      return;
    } else if (_canProceed(state)) {
      context.read<PagesNavigationBloc>().add(NextPageRequestedEvent());
    } else {
      _showValidationMessage(context, state.currentPageIndex);
    }
  }

  bool _canProceed(PagesNavigationState state) {
    return switch (state.currentPageIndex) {
      _ => true,
    };
  }

  void _showValidationMessage(BuildContext context, int pageIndex) {
    final message = switch (pageIndex) {
      _ => 'Please complete this section to continue',
    };

    snackBar(context, message, type: SnackbarType.error);
  }
}
