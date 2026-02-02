import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/custom_circle_progress.dart';
import 'package:flutter_application/core/presentation/ui/snackbar.dart';
import 'package:flutter_application/features/personalization/domain/entity/user_details_entity.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/create_user_details/create_user_details_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/create_user_details/create_user_details_event.dart';
import '../bloc/create_user_details/create_user_details_state.dart';

class CreateUserDetails extends StatefulWidget {
  final UserDetailsEntity userDetails;

  const CreateUserDetails({super.key, required this.userDetails});

  @override
  State<CreateUserDetails> createState() => _CreateUserDetailsState();
}

class _CreateUserDetailsState extends State<CreateUserDetails> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<CreateUserDetailsBloc>()
            ..add(ShowUserDataEvent(userDetails: widget.userDetails)),
      child: BlocConsumer<CreateUserDetailsBloc, CreateUserDetailsState>(
        listener: (context, state) {
          _createUserDetailsListener(context, state);
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomCircleProgress(percent: state.progress),
                    const SizedBox(height: 32),
                    Text(
                      'Creating your account ...',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingSemiBold,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "We're just finishing up creating your account. Please wait a moment.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyRegular.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _createUserDetailsListener(
    BuildContext context,
    CreateUserDetailsState state,
  ) {
    switch (state.status) {
      case CreateUserDetailsStateStatus.initial:
        break;
      case CreateUserDetailsStateStatus.loading:
        break;
      case CreateUserDetailsStateStatus.success:
        snackBar(
          context,
          "User details created successfully",
          type: SnackbarType.success,
        );
        context.go('/home');
        break;
      case CreateUserDetailsStateStatus.failure:
        return snackBar(
          context,
          state.errorMessage ?? "An error occurred",
          type: SnackbarType.error,
        );
    }
  }
}
