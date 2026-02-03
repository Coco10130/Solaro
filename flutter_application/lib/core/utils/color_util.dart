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
}
