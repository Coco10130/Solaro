import 'package:flutter/material.dart';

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
}
