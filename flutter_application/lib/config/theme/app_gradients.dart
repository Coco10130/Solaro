import 'package:flutter/material.dart';

class AppGradients {
  static const primary = LinearGradient(
    colors: [
      Color(0xFF3026B4),
      Color(0xFF7F5AD4),
      Color(0xFFB159D1),
      Color(0xFFDB7CF2),
    ],
    stops: [0.0, 0.5, 0.75, 1.0],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const secondary = LinearGradient(
    colors: [Color(0xFFB4E4E5), Color(0xFF6359F0)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const borderGradient = LinearGradient(
    colors: [Color(0x40E7E5FC), Color(0x00000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
