import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:numberpicker/numberpicker.dart';

class CustomTimePicker extends StatefulWidget {
  const CustomTimePicker({super.key});

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  var hour = 0;
  var minute = 0;
  var timeFormat = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        numberPicker(
          minValue: 0,
          maxValue: 12,
          value: hour,
          onChanged: (value) {
            setState(() {
              hour = value;
            });
          },
        ),
        const SizedBox(width: 32),
        numberPicker(
          minValue: 0,
          maxValue: 59,
          value: minute,
          onChanged: (value) {
            setState(() {
              minute = value;
            });
          },
        ),
        const SizedBox(width: 32),
        numberPicker(
          minValue: 0,
          maxValue: 1,
          value: timeFormat,
          infiniteLoop: false,
          onChanged: (value) {
            setState(() {
              timeFormat = value;
            });
          },
          textMapper: (numberText) {
            if (numberText == '0') {
              return 'AM';
            }
            return 'PM';
          },
        ),
      ],
    );
  }

  Widget numberPicker({
    required int minValue,
    required int maxValue,
    required int value,
    required ValueChanged<int> onChanged,
    TextMapper? textMapper,
    bool infiniteLoop = true,
  }) {
    return NumberPicker(
      minValue: minValue,
      maxValue: maxValue,
      value: value,
      zeroPad: true,
      infiniteLoop: infiniteLoop,
      itemWidth: 80,
      itemHeight: 40,
      onChanged: onChanged,
      textMapper: textMapper,
      textStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 14,
        fontFamily: 'Poppins',
      ),
      selectedTextStyle: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 16,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
      ),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.textPrimary, width: 0.5),
          bottom: BorderSide(color: AppColors.textPrimary, width: 0.5),
        ),
      ),
    );
  }
}
