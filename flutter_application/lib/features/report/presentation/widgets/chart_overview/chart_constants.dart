import 'package:flutter/material.dart';

class ChartConstants {
  ChartConstants._();

  static const zodiacGlyphs = [
    '♈', '♉', '♊', '♋', '♌', '♍',
    '♎', '♏', '♐', '♑', '♒', '♓',
  ];

  static const elementColors = [
    Color(0xFFE57373), // Aries        – Fire
    Color(0xFF81C784), // Taurus       – Earth
    Color(0xFF64B5F6), // Gemini       – Air
    Color(0xFF9575CD), // Cancer       – Water
    Color(0xFFE57373), // Leo          – Fire
    Color(0xFF81C784), // Virgo        – Earth
    Color(0xFF64B5F6), // Libra        – Air
    Color(0xFF9575CD), // Scorpio      – Water
    Color(0xFFE57373), // Sagittarius  – Fire
    Color(0xFF81C784), // Capricorn    – Earth
    Color(0xFF64B5F6), // Aquarius     – Air
    Color(0xFF9575CD), // Pisces       – Water
  ];

  static  Map<double, Color> aspectColors = {
    0.0:   Color(0xFF90CAF9), // Conjunction
    60.0:  Color(0xFFA5D6A7), // Sextile
    90.0:  Color(0xFFEF9A9A), // Square
    120.0: Color(0xFFA5D6A7), // Trine
    180.0: Color(0xFFEF9A9A), // Opposition
  };

  static const aspectOrb = 6.0;
  static const minPlanetGap = 0.14; // radians
}