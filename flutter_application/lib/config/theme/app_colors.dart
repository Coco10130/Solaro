import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF7F5AD4);
  static const Color background = Color(0xFF0A0A0F);
  static const Color card = Color(0xFF1A1A24);
  static const Color surface = Color(0xFF252530);

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFA0A0B8);
  static const Color textMuted = Color(0xFF6B6B80);

  static const Color success = Color(0xFF3AC42F);
  static const Color error = Color(0xFFFF6062);

  static const primaryGradient = LinearGradient(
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

  static const secondaryGradient = LinearGradient(
    colors: [Color(0xFFB4E4E5), Color(0xFF6359F0)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const borderGradient = LinearGradient(
    colors: [Color(0x40E7E5FC), Color(0x00000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const loveGradient = LinearGradient(
    colors: [Color(0xFFFB7185), Color(0xFFDB2777)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const selfGradient = LinearGradient(
    colors: [Color(0xFFFBBF24), Color(0xFFEA580C)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const socialGradient = LinearGradient(
    colors: [Color(0xFFA78BFA), Color(0xFF7C3AED)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

   static const workGradient = LinearGradient(
    colors: [Color(0xFF22D3EE), Color(0xFF2563EB)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
