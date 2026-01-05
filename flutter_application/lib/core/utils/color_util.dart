import 'package:flutter/material.dart';

class ColorUtil {
  static Color hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  static LinearGradient gradient(Color color1, Color color2) {
    return LinearGradient(
      colors: [color1, color2],
      begin: Alignment.topRight,
      end: Alignment.bottomRight,
    );
  }
}
