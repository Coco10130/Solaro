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
      case "uranus":
        return PhosphorIcons.lightning(PhosphorIconsStyle.fill);
      default:
        return PhosphorIcons.question(PhosphorIconsStyle.fill);
    }
  }

  static IconData getRelationshipTypeIcon(
    String heading, {
    bool isFill = false,
  }) {
    switch (heading) {
      case "love":
        return isFill ? PhosphorIconsFill.heart : PhosphorIconsRegular.heart;
      case "business":
        return isFill
            ? PhosphorIconsFill.briefcase
            : PhosphorIconsRegular.briefcase;
      case "friendship":
        return isFill ? PhosphorIconsFill.smiley : PhosphorIconsRegular.smiley;
      case "family":
        return isFill ? PhosphorIconsFill.users : PhosphorIconsRegular.users;
      default:
        return isFill ? PhosphorIconsFill.info : PhosphorIconsRegular.info;
    }
  }
}
