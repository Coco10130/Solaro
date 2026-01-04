import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_application/features/connect/presentation/widgets/circle_container.dart';
import 'package:flutter_application/features/connect/presentation/widgets/heart_icon.dart';
import 'package:go_router/go_router.dart';

class ConnectPage extends StatelessWidget {
  final ConnectNavigationState? connectNavigationState;

  const ConnectPage({super.key, this.connectNavigationState});

  @override
  Widget build(BuildContext context) {
    log("PERSON A PICTURE: ${connectNavigationState?.personA.picture}");
    log("PERSON B PICTURE: ${connectNavigationState?.personB.picture}");
    return Background(
      bottomSafeArea: true,
      type: BackgroundType.secondary,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 18),
        child: _body(context),
      ),
    );
  }

  Widget _body(BuildContext context) {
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
        Expanded(child: _person(context)),
        const SizedBox(height: 24),
        const Spacer(),
      ],
    );
  }

  Widget _person(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _personAddDetails(context, 'Person 1', 'personA'),
        const SizedBox(width: 24),
        Icon(Icons.add_rounded, color: AppColors.textSecondary),
        const SizedBox(width: 24),
        _personAddDetails(context, 'Person 2', 'personB'),
      ],
    );
  }

  Widget _personAddDetails(BuildContext context, String label, String person) {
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
