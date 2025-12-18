import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

enum AppBackgroundType { personalization, home, chat, connection }

class AppBackground extends StatelessWidget {
  final Widget child;
  final AppBackgroundType type;
  final double? botPad;
  final double? topPad;
  const AppBackground({
    super.key,
    required this.child,
    required this.type,
    this.botPad,
    this.topPad,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        image: const DecorationImage(
          image: AssetImage('assets/images/background.png'),
          fit: BoxFit.cover,
        ),
      ),
      // NASA BABA YONG GRADIENT
      child: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient:
              type == AppBackgroundType.personalization ||
                  type == AppBackgroundType.connection
              ? null
              : LinearGradient(
                  colors: [
                    AppColors.background.withValues(alpha: 0),
                    AppColors.background,
                  ],
                  end: Alignment.bottomCenter,
                  begin: Alignment.center,
                  stops: [0.0, 1],
                ),
        ),
        // NASA AT BABA YONG GRADIENT
        child: Container(
          height: double.infinity,
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(16, topPad ?? 24, 16, botPad ?? 24),
          decoration: BoxDecoration(
            gradient:
                type == AppBackgroundType.chat ||
                    type == AppBackgroundType.connection
                ? LinearGradient(
                    colors: [
                      AppColors.background.withValues(alpha: 0),
                      AppColors.background,
                    ],
                    end: Alignment.topCenter,
                    begin: Alignment.center,
                    stops: [0.5, 1],
                  )
                : null,
          ),
          child: SafeArea(bottom: false, child: child),
        ),
      ),
    );
  }
}
