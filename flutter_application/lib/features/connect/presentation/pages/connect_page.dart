import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_application/features/connect/presentation/widgets/circle_container.dart';
import 'package:flutter_application/features/connect/presentation/widgets/heart_icon.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ConnectPage extends StatelessWidget {
  const ConnectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectNavigationBloc, ConnectNavigationState>(
      builder: (context, connectNavigationState) {
        return Stack(
          children: [
            Background(
              bottomSafeArea: true,
              type: BackgroundType.secondary,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 18),
                child: _body(context, connectNavigationState),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _body(
    BuildContext context,
    ConnectNavigationState connectNavigationState,
  ) {
    return Column(
      children: [
        Header(title: 'Link', isNotification: true),
        const SizedBox(height: 24),
        Expanded(child: Center(child: HeartIcon())),
        const SizedBox(height: 24),
        Text(
          'Check your love compatibility',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Add the person's details to see the result",
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        Expanded(child: _person(context, connectNavigationState)),
        const SizedBox(height: 24),
        const Spacer(),
        if (connectNavigationState.bothComplete == true) ...[
          PrimaryButton(
            text: 'CHECK COMPATIBILITY',
            onPressed: () {
              context.read<ConnectNavigationBloc>().add(ResetDataEvent());
              context.push(
                '/check-compatibility-loading',
                extra: connectNavigationState.entity,
              );
            },
          ),
          const SizedBox(height: 6),
        ],
      ],
    );
  }

  Widget _person(
    BuildContext context,
    ConnectNavigationState connectNavigationState,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _personAddDetails(
          context,
          'Person 1',
          'personA',
          connectNavigationState,
        ),
        const SizedBox(width: 24),
        Icon(Icons.add_rounded, color: AppColors.textSecondary),
        const SizedBox(width: 24),
        _personAddDetails(
          context,
          'Person 2',
          'personB',
          connectNavigationState,
        ),
      ],
    );
  }

  Widget _personAddDetails(
    BuildContext context,
    String label,
    String person,
    ConnectNavigationState connectNavigationState,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleContainer(
          person: person,
          connectNavigationState: connectNavigationState,
          onTap: () {
            context.push('/connect-layout', extra: person);
          },
        ),
        const SizedBox(height: 16),
        Text(label, style: TextStyle(color: AppColors.textPrimary)),
      ],
    );
  }
}
