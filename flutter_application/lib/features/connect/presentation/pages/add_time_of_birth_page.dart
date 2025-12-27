import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../gen/assets.gen.dart';
import '../../../personalization/presentation/widget/custom_time_picker.dart';

class AddTimeOfBirthPage extends StatelessWidget {
  const AddTimeOfBirthPage({super.key});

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
            
          },
        ),
        const Spacer(),
      ],
    );
  }
}
