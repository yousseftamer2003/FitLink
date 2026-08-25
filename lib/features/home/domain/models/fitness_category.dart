import 'package:flutter/material.dart';

class FitnessCategory {
  const FitnessCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.coachCount,
    this.gradientColors = const [Color(0xFF006E2F), Color(0xFF22C55E)],
  });

  final String id;
  final String name;
  final IconData icon;
  final int coachCount;
  final List<Color> gradientColors;
}
