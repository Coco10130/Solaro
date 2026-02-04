import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class IconUtils {
  static IconData getPlanetIcon(String planet) {
    switch (planet) {
      case "sun":
        return PhosphorIcons.sun(PhosphorIconsStyle.fill);
      case "moon":
        return PhosphorIcons.moon(PhosphorIconsStyle.fill);
      case "mercury":
        return PhosphorIcons.chatCircleText(PhosphorIconsStyle.fill);
      case "venus":
        return PhosphorIcons.heart(PhosphorIconsStyle.fill);
      case "mars":
        return PhosphorIcons.fire(PhosphorIconsStyle.fill);
      case "jupiter":
        return PhosphorIcons.crown(PhosphorIconsStyle.fill);
      case "saturn":
        return PhosphorIcons.clock(PhosphorIconsStyle.fill);
      case "neptune":
        return PhosphorIcons.drop(PhosphorIconsStyle.fill);
      case "pluto":
        return PhosphorIcons.flame(PhosphorIconsStyle.fill);
      default:
        return PhosphorIcons.question(PhosphorIconsStyle.fill);
    }
  }
}
