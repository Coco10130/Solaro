import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/secondary_button.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../gen/assets.gen.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body(context));
  }

  Widget body(BuildContext context) {
    return Column(
      children: [
        Text(
          "Create an account to save your progress",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SecondaryButton(
                text: 'Continue with Google',
                icon: Assets.icons.google,
                type: SecondaryButtonType.google,
                onPressed: () {
                  context.read<PersonalizationBloc>().add(
                    GoogleRegisterEvent(),
                  );
                },
              ),
              SizedBox(height: 14),
              SecondaryButton(
                text: 'Continue with Apple',
                icon: Assets.icons.apple,
                type: SecondaryButtonType.apple,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
