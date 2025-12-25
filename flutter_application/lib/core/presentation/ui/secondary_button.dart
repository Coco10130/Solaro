import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/custom_ink_well.dart';
import 'package:flutter_application/gen/assets.gen.dart';

enum SecondaryButtonType { google, apple }

class SecondaryButton extends StatelessWidget {
  final String text;
  final AssetGenImage icon;
  final SecondaryButtonType type;
  final VoidCallback? onPressed;

  const SecondaryButton({
    super.key,
    required this.text,
    required this.icon,
    required this.type,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: CardBackground(
        radius: 24,
        child: CustomInkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image(
                  image: icon.provider(),
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                  color: type == SecondaryButtonType.apple
                      ? AppColors.textPrimary
                      : null,
                ),
                SizedBox(width: 12),
                Text(
                  text,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
