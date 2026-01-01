import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(color: AppColors.background),
      child: Center(
        child: CircularProgressIndicator.adaptive(strokeCap: StrokeCap.round),
      ),
    );
  }
}
