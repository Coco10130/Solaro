import 'package:flutter/material.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_holo_date_picker/date_picker_theme.dart';
import 'package:flutter_holo_date_picker/widget/date_picker_widget.dart';
import 'package:intl/intl.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../gen/assets.gen.dart';

class AddDateOfBirthPage extends StatelessWidget {
  final String person;
  const AddDateOfBirthPage({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConnectNavigationBloc, ConnectNavigationState>(
      listener: (context, state) {},
      builder: (context, state) {
        final currentPerson = person == 'personA'
            ? state.entity?.personA
            : state.entity?.personB;
        DateTime initialDate = DateTime.now();
        if (currentPerson?.dateOfBirth != null) {
          initialDate = DateFormat(
            'yyyy-MM-dd',
          ).parse(currentPerson?.dateOfBirth ?? "");
        }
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
                final formattedDate = DateFormat('yyyy-MM-dd').format(newDate);
                context.read<ConnectNavigationBloc>().add(
                  DateOfBirthEvent(dateOfBirth: formattedDate, person: person),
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
          ],
        );
      },
    );
  }
}
