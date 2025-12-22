import 'package:flutter/cupertino.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/widget/custom_time_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../gen/assets.gen.dart';

class TimeOfBirthPage extends StatelessWidget {
  const TimeOfBirthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonalizationBloc, PersonalizationState>(
      builder: (context, state) {
        return Container(child: body(context, state));
      },
    );
  }

  Widget body(BuildContext context, PersonalizationState state) {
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
          "Time is critical for identifying your Houses, Rising sign, and the precise Moon position.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        CustomTimePicker(
          initialTime: state.timeOfBirth.isNotEmpty ? state.timeOfBirth : null,
          onTimeChanged: (value) {
            context.read<PersonalizationBloc>().add(
              TimeOfBirthEvent(timeOfBirth: value),
            );
          },
        ),
        const Spacer()
      ],
    );
  }
}
