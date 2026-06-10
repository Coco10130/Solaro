import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';
import 'package:flutter_application/features/match/presentation/bloc/match/match_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/ui/loading/custom_loading_page.dart';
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
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: CustomLoadingPage(
                label: 'Checking compatibility ...',
                subLabel:
                    "We're analyzing your compatibility. This will only take a moment.",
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
        context.pushReplacement(
          '/match-result',
          extra: state.matchResponseEntity,
        );
        break;
      case MatchStateStatus.failure:
        snackBar(
          context,
          state.errorMessage ?? "An error occurred",
          type: SnackbarType.error,
        );

        context.pop();

        log("Match loading failed: ${state.errorMessage}");
        break;
    }
  }
}
