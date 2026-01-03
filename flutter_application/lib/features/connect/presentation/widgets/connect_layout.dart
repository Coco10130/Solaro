import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/custom_loading_indicator.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/image_picker/image_picker_state.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_date_of_birth_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_name_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_picture_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_place_of_birth_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/add_time_of_birth_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/snackbar.dart';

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
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ConnectNavigationBloc()),
        BlocProvider(create: (context) => ImagePickerBloc()),
      ],
      child: BlocBuilder<ImagePickerBloc, ImagePickerState>(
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
      ),
    );
  }

  Widget _body(
    BuildContext context,
    ConnectNavigationState connectNavigationState,
  ) {
    return Column(
      children: [
        Header(
          title: pageHeaders[connectNavigationState.currentPageIndex],
          showBackButton: true,
          fontSize: 16,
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
          text: connectNavigationState.isLastPage ? "FINISH" : "NEXT",
          onPressed: () => _handleButtonPress(context, connectNavigationState),
        ),
      ],
    );
  }

  void _handleButtonPress(
    BuildContext context,
    ConnectNavigationState connectNavigationState,
  ) {
    if (connectNavigationState.isLastPage) {
      log(
        "PICTURE OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.picture}",
      );
      log(
        "NAME OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.name}",
      );
      log(
        "DATE OF BIRTH OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.dateOfBirth}",
      );
      log(
        "TIME OF BIRTH PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.timeOfBirth}",
      );
      log(
        "PLACE OF BIRTH LAT PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.latitude}",
      );
      log(
        "PLACE OF BIRTH LONG PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.longitude}",
      );
      log(
        "TIMEZONE OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.timezone}",
      );
    } else if (_canProceed(connectNavigationState)) {
      context.read<ConnectNavigationBloc>().add(NextPageRequestedEvent());
    } else {
      _showValidationMessage(context, connectNavigationState.currentPageIndex);
    }
  }

  bool _canProceed(ConnectNavigationState connectNavigationState) {
    return switch (connectNavigationState.currentPageIndex) {
      0 => connectNavigationState.personA.picture?.isNotEmpty == true,
      1 => connectNavigationState.personA.name?.isNotEmpty == true,
      2 => connectNavigationState.personA.dateOfBirth?.isNotEmpty == true,
      3 => connectNavigationState.personA.timeOfBirth?.isNotEmpty == true,
      4 =>
        connectNavigationState.personA.longitude?.toString().isNotEmpty ==
                true ||
            connectNavigationState.personA.latitude?.toString().isNotEmpty ==
                true,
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
