import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../widgets/circle_container.dart';

class AddPicturePage extends StatelessWidget {
  const AddPicturePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Upload a clear photo to help improve the accuracy of your compatibility reading.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 24),
        Expanded(child: _addPicture(context)),
      ],
    );
  }

  Widget _addPicture(BuildContext context) {
    return Center(
      child: CircleContainer(icon: Icons.add_photo_alternate_outlined),
    );
  }
}
