import 'package:flutter/material.dart';

class StringColorUtil {
  static const List<Color> _colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.indigo,
    Colors.pink,
  ];

  static Color getColor(String value) {
    final hash = value.hashCode;
    return _colors[hash % _colors.length];
  }

  static MaterialColor planetColor(String planet) {
    switch (planet) {
      case "sun":
        return Colors.orange;
      case "moon":
        return Colors.blue;
      case "mercury":
        return Colors.lightGreen;
      case "venus":
        return Colors.pink;
      case "mars":
        return Colors.red;
      case "jupiter":
        return Colors.deepPurple;
      case "saturn":
        return Colors.blueGrey;
      case "neptune":
        return Colors.teal;
      case "pluto":
        return Colors.deepOrange;
      case "uranus":
        return Colors.cyan;
      default:
        return Colors.grey;
    }
  }

  static MaterialColor getRelationshipTypeColor(String heading) {
    switch (heading) {
      case "love":
        return Colors.red;
      case "business":
        return Colors.blue;
      case "friendship":
        return Colors.orange;
      case "family":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
  

  // For transit category colors ------------------------
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'harmonious':
        return Color(0xFF10B981);
      case 'tension':
        return Color(0xFFF87171);
      case 'neutral':
        return Color(0xFF8F88A9);
      default:
        return Color(0xFF6B7280);
    }
  }
}
