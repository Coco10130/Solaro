import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

import '../../../gen/assets.gen.dart';

enum BackgroundType { personalization, main, secondary }

class Background extends StatelessWidget {
  final Widget child;
  final BackgroundType type;
  const Background({super.key, required this.child, required this.type});

  @override
  Widget build(BuildContext context) {
    DecorationImage? backgroundImage;

    switch (type) {
      case BackgroundType.personalization:
        backgroundImage = DecorationImage(
          image: Assets.images.background.provider(),
          fit: BoxFit.cover,
        );
        break;
      case BackgroundType.secondary:
        backgroundImage = DecorationImage(
          image: Assets.images.secondBackground.provider(),
          fit: BoxFit.cover,
        );
        break;
      case BackgroundType.main:
        backgroundImage = null;
        break;
    }
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: AppColors.background,
            image: backgroundImage,
          ),
          child: child,
        ),
      ),
    );
  }
}
