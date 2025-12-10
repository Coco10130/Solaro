import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';

class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 8,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(60),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 32,
          height: 8,
          decoration: BoxDecoration(
            gradient: AppGradients.primary,
            borderRadius: BorderRadius.circular(60),
          ),
        ),
      ),
    );
  }
}
