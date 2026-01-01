import 'package:flutter/material.dart';

class ColorUtil {
  static Color hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  static LinearGradient gradient(String color1, String color2) {
    return LinearGradient(
      colors: [hexToColor(color1), hexToColor(color2)],
      begin: Alignment.topRight,
      end: Alignment.bottomRight,
    );
  }
}
