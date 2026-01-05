import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/custom_circle_indicator.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/presentation/bloc/check_compatibility/check_compatibility_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/check_compatibility/check_compatibility_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/check_compatibility/check_compatibility_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckCompatibilityLoadingPage extends StatefulWidget {
  final CheckCompatibilityEntity entity;

  const CheckCompatibilityLoadingPage({super.key, required this.entity});

  @override
  State<CheckCompatibilityLoadingPage> createState() =>
      _CheckCompatibilityLoadingPageState();
}

class _CheckCompatibilityLoadingPageState
    extends State<CheckCompatibilityLoadingPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<CheckCompatibilityBloc>()
            ..add(CheckCompatibility(entity: widget.entity)),
      child: BlocConsumer<CheckCompatibilityBloc, CheckCompatibilityState>(
        listener: (context, state) {
          _buildListener(state);
        },
        builder: (context, state) {
          return Scaffold(
            body: Background(
              type: BackgroundType.secondary,
              child: _buildBody(state),
            ),
          );
        },
      ),
    );
  }

  void _buildListener(CheckCompatibilityState state) {
    if (state.status == CheckCompatibilityStateStatus.failed) {
      log("ERROR IN CHECK COMPATIBILITY: ${state.errorMessage}");
    } 
  }

  Widget _buildBody(CheckCompatibilityState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomCircleProgressIndicator(
              percent: state.progress,
              navigationRoute: '/compatibility-result',
              navigationExtra: state.response,
            ),
            const SizedBox(height: 32),
            _buildLoadingMessage(state),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingMessage(CheckCompatibilityState state) {
    final loadingMessage = _getLoadingMessage(state.progress);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          loadingMessage,
          style: TextStyle(
            fontSize: 18,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "We're analyzing your compatibility. This will only take a moment.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  String _getLoadingMessage(double progress) {
    if (progress < 0.2) return 'Tuning into your shared energy...';
    if (progress < 0.4) return 'Tracing your soul paths...';
    if (progress < 0.6) return 'Reading your cosmic blueprints...';
    if (progress < 0.8) return 'Weaving your destiny lines...';
    if (progress < 0.95) return 'Measuring emotional harmony...';
    return 'Revealing your cosmic bond...';
  }
}
