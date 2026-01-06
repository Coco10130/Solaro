import 'package:flutter/material.dart';
import 'package:flutter_application/gen/assets.gen.dart';

class IconUtils {
  static IconData iconElements(String element) {
    switch (element) {
      case 'Fire':
        return Icons.whatshot_outlined;
      case 'Earth':
        return Icons.public;
      case 'Air':
        return Icons.air_outlined;
      case 'Water':
        return Icons.water_drop_outlined;
      default:
        return Icons.info_outline;
    }
  }

  static Widget getSignIcon(String? sign) {
    switch (sign) {
      case 'Cancer':
        return Image(
          image: Assets.icons.cancer.provider(),
          color: Colors.white,
        );
      case 'Leo':
        return Image(image: Assets.icons.leo.provider(), color: Colors.white);

      default:
        return const Icon(Icons.help_outline, size: 24, color: Colors.white);
    }
  }
}
