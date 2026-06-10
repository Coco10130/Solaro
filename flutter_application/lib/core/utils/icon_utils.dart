import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class IconUtils {
  static IconData getPlanetIcon(String planet) {
    switch (planet) {
      case "sun":
        return PhosphorIcons.sunFill;
      case "moon":
        return PhosphorIcons.moonFill;
      case "mercury":
        return PhosphorIcons.chatCircleTextFill;
      case "venus":
        return PhosphorIcons.heartFill;
      case "mars":
        return PhosphorIcons.fireFill;
      case "jupiter":
        return PhosphorIcons.crownFill;
      case "saturn":
        return PhosphorIcons.clockFill;
      case "neptune":
        return PhosphorIcons.dropFill;
      case "pluto":
        return PhosphorIcons.flameFill;
      case "uranus":
        return PhosphorIcons.lightningFill;
      default:
        return PhosphorIcons.questionFill;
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
