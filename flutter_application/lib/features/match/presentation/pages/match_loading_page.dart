import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';
import 'package:flutter_application/features/match/presentation/bloc/match/match_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_circle_progress.dart';
import '../../../../core/presentation/ui/snackbar.dart';
import '../bloc/match/match_event.dart';
import '../bloc/match/match_state.dart';

class MatchLoadingPage extends StatelessWidget {
  final MatchEntity matchEntity;

  const MatchLoadingPage({super.key, required this.matchEntity});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<MatchBloc>()..add(MatchPartnerEvent(matchEntity: matchEntity)),
      child: BlocConsumer<MatchBloc, MatchState>(
        listener: (context, state) {
          _matchStateListener(context, state);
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
                      'Checking compatibility ...',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingSemiBold,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "We're analyzing your compatibility. This will only take a moment.",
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

  void _matchStateListener(BuildContext context, MatchState state) {
    switch (state.status) {
      case MatchStateStatus.initial:
        break;
      case MatchStateStatus.loading:
        break;
      case MatchStateStatus.success:
        snackBar(
          context,
          "Compatibility check completed successfully",
          type: SnackbarType.success,
        );
        context.go('/home');
        log("Match loading successful: ${state.matchResponseEntity}");
        break;
      case MatchStateStatus.failure:
        snackBar(
          context,
          state.errorMessage ?? "An error occurred",
          type: SnackbarType.error,
        );

        log("Match loading failed: ${state.errorMessage}");
        break;
    }
  }
}
