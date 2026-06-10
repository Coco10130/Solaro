import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';

class ReportSectionTitle extends StatelessWidget {
  final String title;

  const ReportSectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      delay: const Duration(milliseconds: 100),
      child: Text(
        title,
        style: AppTextStyles.headingSemiBold(
          context,
        ).copyWith(fontStyle: FontStyle.italic),
      ),
    );
  }
}
