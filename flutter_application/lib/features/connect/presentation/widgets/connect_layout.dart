import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/custom_loading_indicator.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_state.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_date_of_birth_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_name_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_picture_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_place_of_birth_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_time_of_birth_page.dart';
import 'package:flutter_application/features/connect/presentation/widgets/connect_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/ui/snackbar.dart';

class ConnectLayout extends StatelessWidget {
  final String person;

  const ConnectLayout({super.key, required this.person});

  List<Widget> _getPages(int currentIndex) {
    return [
      AddPicturePage(person: person),
      AddNamePage(person: person),
      AddDateOfBirthPage(person: person),
      AddTimeOfBirthPage(person: person),
      AddPlaceOfBirthPage(person: person),
    ];
  }

  static const List<String> pageHeaders = [
    'Picture',
    'Name',
    'Date of Birth',
    'Time of Birth',
    'Place of Birth',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ImagePickerBloc, ImagePickerState>(
      builder: (context, imagePickerState) {
        return BlocConsumer<ConnectNavigationBloc, ConnectNavigationState>(
          listener: (context, connectNavigationState) {},
          builder: (context, connectNavigationState) {
            final isLoading =
                imagePickerState.status == ImagePickerStateStatus.loading;
            return PopScope(
              canPop: connectNavigationState.isFirstPage,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop && !connectNavigationState.isFirstPage) {
                  context.read<ConnectNavigationBloc>().add(
                    PreviousPageRequestedEvent(),
                  );
                }
              },
              child: Background(
                type: BackgroundType.secondary,
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 24,
                      ),
                      child: _body(context, connectNavigationState),
                    ),
                    if (isLoading)
                      Positioned(
                        top: 0,
                        bottom: 0,
                        left: 0,
                        right: 0,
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
          },
        );
      },
    );
  }

  Widget _body(
    BuildContext context,
    ConnectNavigationState connectNavigationState,
  ) {
    final pages = _getPages(connectNavigationState.currentPageIndex);
    return Column(
      children: [
        ConnectHeader(
          header: pageHeaders[connectNavigationState.currentPageIndex],
          useConnectNav: true,
        ),
        const SizedBox(height: 24),
        ProgressBar(progress: connectNavigationState.progress),
        const SizedBox(height: 24),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: KeyedSubtree(
              key: ValueKey(connectNavigationState.currentPageIndex),
              child: pages[connectNavigationState.currentPageIndex],
            ),
          ),
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          text:
              connectNavigationState.isLastPage &&
                  connectNavigationState.isEditingPersonA
              ? "PROCEED TO 2ND PERSON"
              : connectNavigationState.isLastPage &&
                    connectNavigationState.isEditingPersonA == false
              ? "FINISH"
              : "NEXT",
          onPressed: () => _handleButtonPress(context, connectNavigationState),
        ),
      ],
    );
  }

  void _handleButtonPress(
    BuildContext context,
    ConnectNavigationState connectNavigationState,
  ) {
    if (!connectNavigationState.isLastPage &&
        !_canProceed(connectNavigationState)) {
      _showValidationMessage(context, connectNavigationState.currentPageIndex);
      return;
    }

    if (connectNavigationState.isLastPage) {
      if (!_canProceed(connectNavigationState)) {
        _showValidationMessage(
          context,
          connectNavigationState.currentPageIndex,
        );
        return;
      }
      context.read<ConnectNavigationBloc>().add(StartPersonBPhaseEvent());
      context.read<ImagePickerBloc>().add(RemoveImageEvent(person: person));
      context.go('/connect');
    } else {
      context.read<ConnectNavigationBloc>().add(NextPageRequestedEvent());
    }
  }

  bool _canProceed(ConnectNavigationState state) {
    final currentPerson = person == 'personA'
        ? state.entity?.personA
        : state.entity?.personB;
    final currentPersonPicture = person == 'personA'
        ? state.entity?.personAImage
        : state.entity?.personBImage;

    switch (state.currentPageIndex) {
      case 0:
        return (currentPersonPicture?.isNotEmpty ?? false);
      case 1:
        return (currentPerson?.name?.isNotEmpty ?? false);
      case 2:
        return (currentPerson?.dateOfBirth?.isNotEmpty ?? false);
      case 3:
        return (currentPerson?.timeOfBirth?.isNotEmpty ?? false);
      case 4:
        return (currentPerson?.place?.isNotEmpty ?? false);
      default:
        return true;
    }
  }

  void _showValidationMessage(BuildContext context, int pageIndex) {
    final message = switch (pageIndex) {
      _ => 'Please complete this section to continue',
    };

    snackBar(context, message, type: SnackbarType.error);
  }
}
