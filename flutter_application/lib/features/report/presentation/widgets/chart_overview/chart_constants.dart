import 'package:flutter/material.dart';

class ChartConstants {
  ChartConstants._();

  static const double minPlanetGap = 0.21;
  static const double aspectOrb = 8.0;

  // ── Palette derived from AppColors (dark mode) ────────────────────────────
  //
  //  darkBackground  0xFF0F1626   →  chart canvas bg
  //  darkCard        0xFF161E31   →  inner ring fill tint
  //  darkSurface     0xFF1C2541   →  sector fill tint
  //  darkPrimary     0xFF7C6CFF   →  accent / glyph / ring strokes
  //  darkTextPrimary 0xFFE6ECFF   →  bright labels
  //  darkTextSecondary 0xFF94A3C4 →  mid labels / house numbers
  //  darkBorder      0xFF334155   →  ring / spoke strokes
  //
  //  Element tints – derived from the primary violet hue, shifted around
  //  the same blue-purple family the palette lives in:
  //    Fire  → warm purple-rose  0xFFB06BFF
  //    Earth → teal-steel        0xFF4B8DB8
  //    Air   → primary violet    0xFF7C6CFF
  //    Water → indigo-deep       0xFF4C5ED9

  static const Color chartBg = Color(0xFF0F1626); // darkBackground
  static const Color chartCard = Color(0xFF161E31); // darkCard
  static const Color chartSurface = Color(0xFF1C2541); // darkSurface

  static const Color accentBase = Color(0xFF7C6CFF); // darkPrimary
  static const Color accentLight = Color(0xFFAA9EFF); // primary +40% lightness
  static const Color accentBright = Color(0xFFD4CEFF); // darkTextPrimary tint

  static const Color labelPrimary = Color(0xFFE6ECFF); // darkTextPrimary
  static const Color labelSecondary = Color(0xFF94A3C4); // darkTextSecondary
  static const Color strokeBase = Color(0xFF334155); // darkBorder

  static const Color goldBase = Color(0xFFFFFFFF);
  static const Color goldLight = Color(0xFFFFFFFF);

  // Fire / Earth / Air / Water — purple-family palette
  static const List<Color> elementColors = [
    Color(0xFFB06BFF), // Fire   – warm violet-rose
    Color(0xFF4B8DB8), // Earth  – steel-teal
    Color(0xFF7C6CFF), // Air    – primary violet
    Color(0xFF4C5ED9), // Water  – deep indigo
    Color(0xFFB06BFF),
    Color(0xFF4B8DB8),
    Color(0xFF7C6CFF),
    Color(0xFF4C5ED9),
    Color(0xFFB06BFF),
    Color(0xFF4B8DB8),
    Color(0xFF7C6CFF),
    Color(0xFF4C5ED9),
  ];

  static const List<String> elementNames = ['Fire', 'Earth', 'Air', 'Water'];

  // Aspect colors — harmonics of the palette
  static final Map<double, Color> aspectColors = {
    0.0: Color(0xFFAA9EFF), // Conjunction  – light violet
    60.0: Color(0xFF4B8DB8), // Sextile      – steel-teal
    90.0: Color(0xFFB06BFF), // Square       – warm violet
    120.0: Color(0xFF4C5ED9), // Trine        – deep indigo
    180.0: Color(0xFFE6ECFF), // Opposition   – bright (full contrast)
  };

  static final Map<double, List<double>> aspectDashes = {
    0.0: [],
    60.0: [3, 3],
    90.0: [5, 3],
    120.0: [],
    180.0: [8, 3],
  };

  // ── Zodiac metadata ───────────────────────────────────────────────────────

  static const List<String> zodiacGlyphs = [
    '♈',
    '♉',
    '♊',
    '♋',
    '♌',
    '♍',
    '♎',
    '♏',
    '♐',
    '♑',
    '♒',
    '♓',
  ];

  static const List<String> zodiacNames = [
    'ARIES',
    'TAURUS',
    'GEMINI',
    'CANCER',
    'LEO',
    'VIRGO',
    'LIBRA',
    'SCORPIO',
    'SAGITTARIUS',
    'CAPRICORN',
    'AQUARIUS',
    'PISCES',
  ];

  static const List<String> zodiacSignNames = [
    'Aries',
    'Taurus',
    'Gemini',
    'Cancer',
    'Leo',
    'Virgo',
    'Libra',
    'Scorpio',
    'Sagittarius',
    'Capricorn',
    'Aquarius',
    'Pisces',
  ];

  static const List<String> zodiacDates = [
    '21 MAR – 19 APR',
    '20 APR – 20 MAY',
    '21 MAY – 21 JUN',
    '22 JUN – 22 JUL',
    '23 JUL – 22 AUG',
    '23 AUG – 22 SEP',
    '23 SEP – 23 OCT',
    '24 OCT – 21 NOV',
    '22 NOV – 21 DEC',
    '22 DEC – 19 JAN',
    '20 JAN – 18 FEB',
    '19 FEB – 20 MAR',
  ];

  // ── Constellation dot patterns ────────────────────────────────────────────

  static const List<List<List<double>>> constellationDots = [
    [
      [0, 0],
      [12, -7],
      [24, -3],
      [18, 8],
      [6, 9],
    ],
    [
      [0, 3],
      [9, -5],
      [20, -8],
      [28, 0],
      [16, 9],
      [4, 11],
    ],
    [
      [0, 7],
      [7, -2],
      [16, -9],
      [26, -5],
      [34, 4],
      [24, 11],
      [12, 9],
    ],
    [
      [0, 0],
      [10, -5],
      [22, 0],
      [16, 10],
      [4, 7],
    ],
    [
      [0, -3],
      [9, 5],
      [20, 9],
      [28, 0],
      [18, -7],
      [6, -9],
    ],
    [
      [0, 5],
      [9, -1],
      [18, -7],
      [27, 0],
      [20, 9],
      [8, 11],
    ],
    [
      [0, 0],
      [10, -7],
      [22, -3],
      [30, 5],
      [18, 9],
      [6, 5],
    ],
    [
      [0, 7],
      [7, -1],
      [16, -9],
      [25, -3],
      [22, 7],
      [10, 9],
    ],
    [
      [0, 0],
      [12, 5],
      [24, -1],
      [32, -9],
      [26, -17],
      [14, -11],
      [2, -7],
    ],
    [
      [0, -3],
      [9, 5],
      [18, 9],
      [26, 1],
      [20, -7],
      [8, -9],
    ],
    [
      [0, 3],
      [9, -3],
      [20, -7],
      [30, 0],
      [24, 9],
      [12, 11],
    ],
    [
      [0, 0],
      [10, -5],
      [22, 0],
      [18, 9],
      [6, 7],
    ],
  ];

  // ── Ring radius multipliers ───────────────────────────────────────────────

  static const double kNmOut = 0.976;
  static const double kNmIn = 0.900;
  static const double kZOut = 0.898;
  static const double kZIn = 0.760;
  static const double kDtOut = 0.758;
  static const double kDtIn = 0.660;
  static const double kCoOut = 0.658;
  static const double kCoIn = 0.530;
  static const double kPlanet = 0.595;
  static const double kHOut = 0.528;
  static const double kHIn = 0.390;
  static const double kCore = 0.385;
  static const double kCoreI = 0.310;
}
