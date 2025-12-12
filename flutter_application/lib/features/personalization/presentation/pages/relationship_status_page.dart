import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class RelationshipStatusPage extends StatelessWidget {
  const RelationshipStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: body());
  }

  Widget body() {
    return Column(
      children: [
        Text(
          "Which word best describes your relationship status?",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
