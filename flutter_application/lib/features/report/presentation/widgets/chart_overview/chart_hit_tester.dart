import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';

class ChartHitTester {
  ChartHitTester._();

  /// Returns the planet closest to [tapPosition], or null if none within [threshold].
  static ChartPlanetEntity? findTappedPlanet({
    required Offset tapPosition,
    required List<ChartPlanetEntity> planets,
    required double ascendantDegree,
    required double planetRingR,
    required Offset center,
    double threshold = 20.0,
  }) {
    if (planets.isEmpty) return null;

    final sorted = [...planets]
      ..sort((a, b) => a.longitude.compareTo(b.longitude));

    final angles = sorted
        .map((p) => ChartPaintHelpers.toAngle(p.longitude, ascendantDegree))
        .toList();

    // Apply same spread logic as PlanetsPainter
    for (int i = 1; i < angles.length; i++) {
      var diff = angles[i] - angles[i - 1];
      while (diff > 0) {
        diff -= 2 * pi;
      }
      while (diff < -2 * pi) {
        diff += 2 * pi;
      }
      if (diff.abs() < ChartConstants.minPlanetGap) {
        angles[i] = angles[i - 1] - ChartConstants.minPlanetGap;
      }
    }

    ChartPlanetEntity? closest;
    double minDist = threshold;

    for (int i = 0; i < sorted.length; i++) {
      final pos = ChartPaintHelpers.pointAt(center, planetRingR, angles[i]);
      final dist = (tapPosition - pos).distance;
      if (dist < minDist) {
        minDist = dist;
        closest = sorted[i];
      }
    }

    return closest;
  }

  /// Returns the zodiac sign name for a given ecliptic longitude.
  static String zodiacSign(double longitude) {
    const signs = [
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
    final index = (longitude / 30).floor() % 12;
    return signs[index];
  }

  /// Returns degrees within the sign (0–29).
  static double degreesInSign(double longitude) => longitude % 30;

  /// Returns the house number (1–12) for a given longitude.
  static int houseNumber(double longitude, List<double> houseCusps) {
    if (houseCusps.length < 12) return 1;
    for (int i = 0; i < 12; i++) {
      final current = houseCusps[i] % 360;
      final next = houseCusps[(i + 1) % 12] % 360;
      final lon = longitude % 360;
      if (next > current) {
        if (lon >= current && lon < next) return i + 1;
      } else {
        if (lon >= current || lon < next) return i + 1;
      }
    }
    return 1;
  }
}
