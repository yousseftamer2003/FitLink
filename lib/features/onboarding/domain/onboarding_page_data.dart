import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class OnboardingPageData {
  const OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.heroGradient,
    required this.accentColor,
    this.features = const [],
    this.heroIcon,
    this.heroIcons,
    this.statChips = const [],
  });

  final String title;
  final String subtitle;
  final List<Color> heroGradient;
  final Color accentColor;
  final List<OnboardingFeatureData> features;
  final IconData? heroIcon;
  final List<IconData>? heroIcons;
  final List<String> statChips;
}

class OnboardingFeatureData {
  const OnboardingFeatureData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
}

const onboardingPages = [
  OnboardingPageData(
    title: 'Your Fitness Journey\nStarts Here',
    subtitle:
        'Find certified coaches across the Arab world and train on your terms.',
    heroGradient: [AppColors.primary, AppColors.primaryContainer],
    accentColor: AppColors.primary,
    heroIcons: [
      Icons.fitness_center_rounded,
      Icons.groups_rounded,
      Icons.emoji_events_rounded,
    ],
    statChips: ['500+ Coaches', 'Arab World', 'Verified Pros'],
  ),
  OnboardingPageData(
    title: 'Work with Professional\nCoaches',
    subtitle: 'Elite training tailored to your goals.',
    heroGradient: [AppColors.onPrimaryContainer, AppColors.primary],
    accentColor: AppColors.primaryContainer,
    heroIcon: Icons.sports_gymnastics_rounded,
    features: [
      OnboardingFeatureData(
        icon: Icons.fitness_center_rounded,
        title: 'Workout Plans',
        subtitle: 'Routines built for you.',
        color: AppColors.primary,
      ),
      OnboardingFeatureData(
        icon: Icons.restaurant_rounded,
        title: 'Nutrition Plans',
        subtitle: 'Fuel for performance.',
        color: AppColors.primaryContainer,
      ),
      OnboardingFeatureData(
        icon: Icons.chat_bubble_rounded,
        title: 'Daily Follow-up',
        subtitle: 'Chat with your coach.',
        color: AppColors.tertiaryContainer,
      ),
    ],
  ),
  OnboardingPageData(
    title: 'Become a Coach',
    subtitle:
        'Grow your fitness business and reach thousands of clients across the Arab world.',
    heroGradient: [AppColors.primary, AppColors.onPrimaryContainer],
    accentColor: AppColors.tertiaryContainer,
    heroIcon: Icons.trending_up_rounded,
    statChips: ['Grow Revenue', 'Manage Clients', 'Build Brand'],
  ),
];
