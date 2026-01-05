import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/custom_ink_well.dart';

class BackButtonWidget extends StatelessWidget {
  final VoidCallback? onTap;
  const BackButtonWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CardBackground(
      radius: 500,
      child: CustomInkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
