import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/custom_input_field.dart';

import '../../../../config/theme/app_colors.dart';

class AddPlaceOfBirthPage extends StatelessWidget {
  const AddPlaceOfBirthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: Text(
            "Your place of birth allows us to calculate precise planetary positions for your reading.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: CustomInputField(hintText: 'Place of Birth')),
      ],
    );
  }
}
