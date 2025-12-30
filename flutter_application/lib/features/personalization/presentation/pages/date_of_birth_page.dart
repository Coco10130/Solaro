import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/navigation/navigation_state.dart';
import 'package:flutter_application/gen/assets.gen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:intl/intl.dart';

import '../bloc/navigation/navigation_event.dart';

class DateOfBirthPage extends StatelessWidget {
  const DateOfBirthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NavigationBloc, NavigationState>(
      listenWhen: (previous, current) =>
          previous.dateOfBirth != current.dateOfBirth,
      listener: (context, state) {},
      builder: (context, state) {
        return Container(child: body(context, state));
      },
    );
  }

  Widget body(BuildContext context, NavigationState state) {
    DateTime initialDate = DateTime.now();
    if (state.dateOfBirth.isNotEmpty) {
      initialDate = DateFormat('yyyy-MM-dd').parse(state.dateOfBirth);
    }
    return Column(
      children: [
        const SizedBox(height: 24),
        Expanded(
          child: Container(
            alignment: Alignment.bottomCenter,
            child: Image(image: Assets.images.timeAndDate.provider()),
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
          initialDate: initialDate,
          onChange: (DateTime newDate, _) {
            final formattedDate = DateFormat('yyyy-MM-dd').format(newDate);
            context.read<NavigationBloc>().add(
              DateOfBirthEvent(dateOfBirth: formattedDate),
            );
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
        const SizedBox(height: 24),
      ],
    );
  }
}
