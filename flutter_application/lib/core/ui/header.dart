import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/back_button.dart';
import 'package:go_router/go_router.dart';

import 'card_background.dart';

class Header extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final bool isChat;
  const Header({
    super.key,
    this.title = '',
    this.showBackButton = false,
    this.isChat = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (showBackButton)
          BackButtonWidget(
            onTap: () {
              context.pop();
            },
          ),
        Text(
          title,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        isChat ? chatButton() : notificationButton(),
      ],
    );
  }

  Widget notificationButton() {
    return CardBackground(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
        child: Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
      ),
    );
  }

  Widget chatButton() {
    return CardBackground(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
        child: Icon(Icons.person_add, color: AppColors.textPrimary),
      ),
    );
  }
}
