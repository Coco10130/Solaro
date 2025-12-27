import 'package:flutter/material.dart';
import 'package:flutter_holo_date_picker/date_picker_theme.dart';
import 'package:flutter_holo_date_picker/widget/date_picker_widget.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../gen/assets.gen.dart';

class AddDateOfBirthPage extends StatelessWidget {
  const AddDateOfBirthPage({super.key});

  @override
  Widget build(BuildContext context) {
    DateTime initialDate = DateTime.now();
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
          "Your date of birth is used to understand your core astrological traits and influences.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        DatePickerWidget(
          dateFormat: "MMMM/dd/yyyy",
          initialDate: initialDate,
          onChange: (DateTime newDate, _) {
            // final formattedDate = DateFormat('yyyy-MM-dd').format(newDate);
          },
          pickerTheme: DateTimePickerTheme(
            backgroundColor: Colors.transparent,
            itemTextStyle: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
            dividerColor: AppColors.textSecondary,
            dividerThickness: 1,
            diameterRatio: 3,
            dividerSpacing: 16,
            squeeze: 0.9,
          ),
        ),
        Expanded(child: Container()),
      ],
    );
  }
}
