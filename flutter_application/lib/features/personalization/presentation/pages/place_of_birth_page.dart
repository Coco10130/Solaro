import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/shared/widget/custom_input_field.dart';

class PlaceOfBirthPage extends StatelessWidget {
  const PlaceOfBirthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body(context));
  }

  Widget body(BuildContext context) {
    return Column(
      children: [
        Text(
          "We will evaluate the position of stars and planets in your birthplace at the time you were born.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        CustomInputField(hintText: 'Birth place'),
      ],
    );
  }
}
