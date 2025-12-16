import 'dart:ui';

class PlanetaryHoursData {
  final String planet;
  final String time;
  final double percent;
  final Color color1;
  final Color color2;

  PlanetaryHoursData({
    required this.planet,
    required this.time,
    required this.percent,
    required this.color1,
    required this.color2,
  });
}

final List<PlanetaryHoursData> planetaryHoursList = [
  PlanetaryHoursData(
    planet: 'Venus',
    time: '6-7 AM',
    percent: 0.35,
    color1: Color(0xFFFCA5A5),
    color2: Color(0xFFDC2626),
  ),
  PlanetaryHoursData(
    planet: 'Mercury',
    time: '6-7 AM',
    percent: 0.25,
    color1: Color(0xFFFFD54F),
    color2: Color(0xFFFFB300),
  ),
  PlanetaryHoursData(
    planet: 'Moon',
    time: '6-7 AM',
    percent: 0.20,
    color1: Color(0xFFD1D5DB),
    color2: Color(0xFF4B5563),
  ),
  PlanetaryHoursData(
    planet: 'Saturn',
    time: '6-7 AM',
    percent: 0.20,
    color1: Color(0xFFD8B4FE),
    color2: Color(0xFF9333EA),
  ),
];
