import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/personalization/presentation/widget/interest_card.dart';

class InterestPage extends StatelessWidget {
  const InterestPage({super.key});

  static final List<String> interest = [
    'money',
    'business',
    'family',
    'career',
    'other',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(child: body());
  }

  Widget body() {
    return Column(
      children: [
        Text(
          "What interest you most in life?",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: Center(
            child: GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // number of columns
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 3,
              ),
              itemCount: interest.length,
              itemBuilder: (context, index) {
                return InterestCard(interest: interest[index]);
              },
            ),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
