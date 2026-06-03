import 'dart:math';
import 'dart:ui';
import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';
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
    double threshold = 22.0,
  }) {
    if (planets.isEmpty) return null;

    final sorted = [...planets]
      ..sort((a, b) => a.longitude.compareTo(b.longitude));
    final angles = sorted
        .map((p) => ChartPaintHelpers.toAngle(p.longitude, ascendantDegree))
        .toList();

    // Same spread logic as PlanetsPainter — fixed infinite-loop guard
    for (int i = 1; i < angles.length; i++) {
      var diff = angles[i] - angles[i - 1];
      int guard = 0;
      while (diff > 1e-9 && guard++ < 100) {
        diff -= 2 * pi;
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
  static String zodiacSign(double longitude) =>
      ChartConstants.zodiacSignNames[(longitude / 30).floor() % 12];

  /// Returns degrees within the sign (0–29.99…).
  static double degreesInSign(double longitude) => longitude % 30;

  /// Returns the element name for a given longitude.
  static String element(double longitude) =>
      ChartConstants.elementNames[(longitude / 30).floor() % 4];

  /// Returns the house number (1–12) for a given longitude.
  /// Fixed: handles houses that straddle the 0°/360° boundary correctly.
  static int houseNumber(double longitude, List<double> houseCusps) {
    if (houseCusps.length < 12) return 1;

    final lon = longitude % 360;

    for (int i = 0; i < 12; i++) {
      final current = houseCusps[i] % 360;
      final next = houseCusps[(i + 1) % 12] % 360;

      final inHouse = next > current
          ? lon >= current && lon < next
          : lon >= current || lon < next; // straddles 0°

      if (inHouse) return i + 1;
    }
    return 1;
  }
}
