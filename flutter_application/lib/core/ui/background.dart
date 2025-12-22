import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

import '../../gen/assets.gen.dart';

enum BackgroundType { personalization, main, secondary }

class Background extends StatelessWidget {
  final Widget child;
  final BackgroundType type;
  const Background({super.key, required this.child, required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // bottom: false,
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            image: type == BackgroundType.personalization
                ? DecorationImage(
                    image: Assets.images.background.provider(),
                    fit: BoxFit.cover,
                  )
                : null,
            color: AppColors.background,
          ),
          child: child,
        ),
      ),
    );
  }
}
