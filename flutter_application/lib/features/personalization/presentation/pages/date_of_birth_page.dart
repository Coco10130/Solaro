import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';

class DateOfBirthPage extends StatelessWidget {
  const DateOfBirthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body(context));
  }

  Widget body(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.textMuted),
          ),
          child: Center(
            child: Text(
              'Animation',
              style: TextStyle(color: AppColors.textMuted, fontSize: 24),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          "Date is significant for determining your sun sign, numerology, and compatibility.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        DatePickerWidget(
          dateFormat: "MMMM/dd/yyyy",
          onChange: (DateTime newDate, _) {},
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
      ],
    );
  }
}
