import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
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

/// The onboarding slides, translated for the current language.
List<OnboardingPageData> onboardingPages(AppLocalizations l10n) {
  return [
    OnboardingPageData(
      title: l10n.onboardingPage1Title,
      subtitle: l10n.onboardingPage1Subtitle,
      heroGradient: [AppColors.primary, AppColors.primaryContainer],
      accentColor: AppColors.primary,
      heroIcons: [
        Icons.fitness_center_rounded,
        Icons.groups_rounded,
        Icons.emoji_events_rounded,
      ],
      statChips: [
        l10n.onboardingStatCoaches,
        l10n.onboardingStatArabWorld,
        l10n.onboardingStatVerified,
      ],
    ),
    OnboardingPageData(
      title: l10n.onboardingPage2Title,
      subtitle: l10n.onboardingPage2Subtitle,
      heroGradient: [AppColors.onPrimaryContainer, AppColors.primary],
      accentColor: AppColors.primaryContainer,
      heroIcon: Icons.sports_gymnastics_rounded,
      features: [
        OnboardingFeatureData(
          icon: Icons.fitness_center_rounded,
          title: l10n.onboardingFeatureWorkoutTitle,
          subtitle: l10n.onboardingFeatureWorkoutSubtitle,
          color: AppColors.primary,
        ),
        OnboardingFeatureData(
          icon: Icons.restaurant_rounded,
          title: l10n.onboardingFeatureNutritionTitle,
          subtitle: l10n.onboardingFeatureNutritionSubtitle,
          color: AppColors.primaryContainer,
        ),
        OnboardingFeatureData(
          icon: Icons.chat_bubble_rounded,
          title: l10n.onboardingFeatureFollowUpTitle,
          subtitle: l10n.onboardingFeatureFollowUpSubtitle,
          color: AppColors.tertiaryContainer,
        ),
      ],
    ),
    OnboardingPageData(
      title: l10n.onboardingPage3Title,
      subtitle: l10n.onboardingPage3Subtitle,
      heroGradient: [AppColors.primary, AppColors.onPrimaryContainer],
      accentColor: AppColors.tertiaryContainer,
      heroIcon: Icons.trending_up_rounded,
      statChips: [
        l10n.onboardingStatGrowRevenue,
        l10n.onboardingStatManageClients,
        l10n.onboardingStatBuildBrand,
      ],
    ),
  ];
}
