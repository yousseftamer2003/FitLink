import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/home/domain/models/fitness_category.dart';
import 'package:flutter/material.dart';

class SpecializationVisuals {
  SpecializationVisuals._();

  static const _gradients = [
    [AppColors.primary, AppColors.primaryContainer],
    [AppColors.secondary, Color(0xFF9CA3AF)],
    [AppColors.onPrimaryContainer, AppColors.inversePrimary],
    [AppColors.tertiary, AppColors.tertiaryContainer],
  ];

  /// Builds a card for [specialization]. Pass [displayName] so the card shows
  /// the label for the active language instead of the raw API name.
  static FitnessCategory toCategory(
    SpecializationEntity specialization, {
    int index = 0,
    String? displayName,
  }) {
    return FitnessCategory(
      id: specialization.id.toString(),
      name: displayName ?? specialization.name,
      icon: iconFor(specialization.name, slug: specialization.slug),
      coachCount: 0,
      gradientColors: _gradients[index % _gradients.length],
    );
  }

  static IconData iconFor(String name, {String? slug}) {
    final key = '${name.toLowerCase()} ${(slug ?? '').toLowerCase()}';
    if (key.contains('yoga') || key.contains('mind') || key.contains('meditat')) {
      return Icons.self_improvement_rounded;
    }
    if (key.contains('box') || key.contains('combat') || key.contains('mma')) {
      return Icons.sports_mma_rounded;
    }
    if (key.contains('calisthen')) {
      return Icons.accessibility_new_rounded;
    }
    if (key.contains('nutrition') || key.contains('diet')) {
      return Icons.restaurant_rounded;
    }
    if (key.contains('cross')) {
      return Icons.sports_gymnastics_rounded;
    }
    if (key.contains('cardio') || key.contains('run')) {
      return Icons.directions_run_rounded;
    }
    return Icons.fitness_center_rounded;
  }
}
