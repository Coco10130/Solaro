import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/back_button.dart';
import 'package:flutter_application/core/presentation/ui/notification_button.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import 'card_background.dart';

class Header extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final bool isChat;
  final bool isNotification;
  final bool isAddFriend;
  final bool isSettings;
  final double? fontSize;
  final bool useConnectNav;
  const Header({
    super.key,
    this.title = '',
    this.showBackButton = false,
    this.isChat = false,
    this.isNotification = false,
    this.isAddFriend = false,
    this.fontSize = 24,
    this.isSettings = false,
    this.useConnectNav = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        showBackButton
            ? Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: BackButtonWidget(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/home');
                      }
                    },
                  ),
                ),
              )
            : SizedBox.shrink(),
        Expanded(
          flex: 2,
          child: Text(
            title,
            textAlign: showBackButton ? TextAlign.center : null,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Align(
            alignment: Alignment.centerRight,
            child: isChat
                ? chatButton()
                : isNotification
                ? NotificationButton()
                : isSettings
                ? settingsButton(context)
                : isAddFriend
                ? addFriendButton()
                : Container(),
          ),
        ),
      ],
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

  Widget addFriendButton() {
    return CardBackground(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
        child: Icon(Icons.person_add_alt, color: AppColors.textPrimary),
      ),
    );
  }

  Widget settingsButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/settings');
      },
      child: CardBackground(
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
          child: Icon(
            PhosphorIcons.gearSix(PhosphorIconsStyle.fill),
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
