import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';

class NotificationButton extends StatelessWidget {
  const NotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CardBackground(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
        child: Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
      ),
    );
  }
}
