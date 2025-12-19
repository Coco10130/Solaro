import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:numberpicker/numberpicker.dart';

class CustomTimePicker extends StatefulWidget {
  final ValueChanged<String> onTimeChanged;
  final String? initialTime;

  const CustomTimePicker({
    super.key,
    required this.onTimeChanged,
    this.initialTime,
  });

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  late int hour;
  late int minute;
  late int timeFormat;

  @override
  void initState() {
    super.initState();
    _parseInitialTime();
  }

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
            _emitTime();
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
            _emitTime();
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
            _emitTime();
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

  void _emitTime() {
    final time = TimeUtils.to24HourFormat(
      hour: hour == 0 ? 12 : hour,
      minute: minute,
      timeFormat: timeFormat,
    );

    widget.onTimeChanged(time);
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

  void _parseInitialTime() {
    if (widget.initialTime != null && widget.initialTime!.isNotEmpty) {
      try {
        // Assuming initialTime is in 24-hour format like "14:30" or "HH:mm"
        final parts = widget.initialTime!.split(':');
        if (parts.length == 2) {
          final hour24 = int.parse(parts[0]);
          final min = int.parse(parts[1]);

          // Convert 24-hour to 12-hour format
          if (hour24 == 0) {
            hour = 12;
            timeFormat = 0; // AM
          } else if (hour24 < 12) {
            hour = hour24;
            timeFormat = 0; // AM
          } else if (hour24 == 12) {
            hour = 12;
            timeFormat = 1; // PM
          } else {
            hour = hour24 - 12;
            timeFormat = 1; // PM
          }

          minute = min;
          return;
        }
      } catch (e) {
        // If parsing fails, use default values
      }
    }

    // Default values if no initial time or parsing failed
    hour = 0;
    minute = 0;
    timeFormat = 0;
  }
}
