import 'dart:developer';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/custom_circle_indicator.dart';
import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_event.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_imports.dart';
import 'package:go_router/go_router.dart';

import '../bloc/personalization/personalization_state.dart';

class CreatingUserInfoPage extends StatefulWidget {
  final PersonalizationEntity request;
  const CreatingUserInfoPage({super.key, required this.request});

  @override
  State<CreatingUserInfoPage> createState() => _CreatingUserInfoPageState();
}

class _CreatingUserInfoPageState extends State<CreatingUserInfoPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<PersonalizationBloc>()
            ..add(CreateUserInfoEvent(request: widget.request)),
      child: BlocConsumer<PersonalizationBloc, PersonalizationState>(
        listener: (context, state) {
          _buildListener(state);
        },
        builder: (context, state) {
          return Background(
            type: BackgroundType.secondary,
            child: _buildBody(state.progress),
          );
        },
      ),
    );
  }

  void _buildListener(PersonalizationState state) {
    if (state.status == PersonalizationStateStatus.failed) {
      log('ERROR IN CREATING USER INFO: ${state.errorMessage}');
      snackBar(
        context,
        state.errorMessage ?? "Error",
        type: SnackbarType.error,
      );
    } else if (state.status == PersonalizationStateStatus.success) {
      log('SUCCESS IN CREATING USER INFO');
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          context.go('/home');
        }
      });
    }
  }

  Widget _buildBody(double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomCircleProgressIndicator(percent: progress),
            const SizedBox(height: 32),
            _buildLoadingMessage(progress),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingMessage(double progress) {
    final loadingMessage = _getLoadingMessage(progress);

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
          "We're just finishing up creating your account. Please wait a moment.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  String _getLoadingMessage(double progress) {
    if (progress < 0.3) return 'Preparing your data...';
    if (progress < 0.5) return 'Validating information...';
    if (progress < 0.7) return 'Creating your account...';
    if (progress < 0.9) return 'Setting up your profile...';
    return 'Almost there...';
  }
}
