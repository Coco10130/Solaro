import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/navigation/navigation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/navigation/navigation_event.dart';
import '../widgets/square_selection.dart';

class GenderPage extends StatelessWidget {
  const GenderPage({super.key});

  final List<Map<String, dynamic>> genders = const [
    {'label': 'Male', 'icon': Icons.male},
    {'label': 'Female', 'icon': Icons.female},
    {'label': 'Transgender', 'icon': Icons.transgender},
    {'label': 'Prefer not to say', 'icon': Icons.person_outline_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc, NavigationState>(
      builder: (context, state) {
        return Container(child: body(context, state.gender));
      },
    );
  }

  Widget body(BuildContext context, String selectedGender) {
    return Column(
      children: [
        const SizedBox(height: 24),
        Text(
          "Gender is important for personalizing your relationship guide and well-being readings",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        genderSelection(context, selectedGender),
      ],
    );
  }

  Widget genderSelection(BuildContext context, String selectedGender) {
    return Expanded(
      child: Center(
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 32,
          mainAxisSpacing: 32,
          childAspectRatio: 0.9,
          children: genders.map((gender) {
            final label = gender['label'];
            final icon = gender['icon'];
            final isSelected = selectedGender == label;
            return GestureDetector(
              onTap: () {
                context.read<NavigationBloc>().add(SelectGenderEvent(label));
              },
              child: Column(
                children: [
                  SquareSelection(icon: icon, isSelected: isSelected),
                  const SizedBox(height: 12),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: isSelected
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                    child: Text(label, textAlign: TextAlign.center),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
