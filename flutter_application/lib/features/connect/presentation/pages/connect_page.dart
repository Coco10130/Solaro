import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/core/ui/primary_button.dart';
import 'package:flutter_application/features/connect/presentation/widgets/circle_container.dart';
import 'package:flutter_application/features/connect/presentation/widgets/heart_icon.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/ui/header.dart';

class ConnectPage extends StatelessWidget {
  const ConnectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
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
        PrimaryButton(
          text: 'Check Compatibility',
          onPressed: () {
            context.push('/check-compatibility-loading');
          },
        ),
      ],
    );
  }

  Widget _person(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _personAddDetails(context, 'Person 1'),
        const SizedBox(width: 24),
        Icon(Icons.add_rounded, color: AppColors.textSecondary),
        const SizedBox(width: 24),
        _personAddDetails(context, 'Person 2'),
      ],
    );
  }

  Widget _personAddDetails(BuildContext context, String person) {
    return GestureDetector(
      onTap: () {
        context.push('/connect-layout');
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleContainer(),
          const SizedBox(height: 16),
          Text(person, style: TextStyle(color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}
