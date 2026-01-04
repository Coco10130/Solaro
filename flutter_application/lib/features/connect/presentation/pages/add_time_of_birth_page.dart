import 'package:flutter/material.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/custom_time_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../gen/assets.gen.dart';

class AddTimeOfBirthPage extends StatelessWidget {
  final String person;
  const AddTimeOfBirthPage({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            alignment: Alignment.bottomCenter,
            child: Image(image: Assets.images.timeAndDate.provider()),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          "Knowing the time of birth helps improve accuracy by refining your birth chart details.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        CustomTimePicker(
          onTimeChanged: (value) {
            context.read<ConnectNavigationBloc>().add(
              TimeOfBirthEvent(timeOfBirth: value, person: person),
            );
          },
        ),
        const Spacer(),
      ],
    );
  }
}
