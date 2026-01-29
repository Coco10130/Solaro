import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class UploadPicture extends StatelessWidget {
  const UploadPicture({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildAddPicture(),
        const SizedBox(width: 24),
        Icon(
          PhosphorIcons.plus(PhosphorIconsStyle.regular),
          color: AppColors.textTertiary,
        ),
        const SizedBox(width: 24),
        _buildAddPicture(),
      ],
    );
  }

  Widget _buildAddPicture() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.card,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              color: AppColors.secondaryBackground,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                PhosphorIconsRegular.camera,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text("Name", style: AppTextStyles.bodySemiBold),
      ],
    );
  }
}
