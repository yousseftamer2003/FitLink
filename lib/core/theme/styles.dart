import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Typography tokens from docs/DESIGN.md — uses system default font.
class Styles {
  Styles._();

  static TextStyle textWeight700 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
    height: 1.5,
  );

  static TextStyle textWeight600 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
    height: 1.5,
  );

  static TextStyle textWeight500 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurface,
    height: 1.5,
  );

  static TextStyle textWeight400 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
    height: 1.5,
  );

  static TextStyle textWeight300 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w300,
    color: AppColors.onSurface,
    height: 1.5,
  );

  // headline-lg-mobile
  static TextStyle headlineLgMobile = TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
    height: 36 / 28,
    letterSpacing: -0.28,
  );

  // headline-md
  static TextStyle headlineMd = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
    height: 32 / 24,
  );

  // title-lg
  static TextStyle titleLg = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
    height: 28 / 20,
  );

  // body-lg
  static TextStyle bodyLg = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
    height: 28 / 18,
  );

  // body-md
  static TextStyle bodyMd = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
    height: 24 / 16,
  );

  // label-lg
  static TextStyle labelLg = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onPrimary,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  // label-sm
  static TextStyle labelSm = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurfaceVariant,
    height: 16 / 12,
  );

  // Screen-specific aliases
  static TextStyle onboardingTitle = headlineLgMobile;
  static TextStyle onboardingSubtitle = bodyLg;
  static TextStyle featureTitle = titleLg.copyWith(color: AppColors.onSurface);
  static TextStyle featureSubtitle = labelSm;
  static TextStyle buttonLabel = labelLg;
  static TextStyle skipLabel = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurfaceVariant,
    height: 20 / 14,
  );
  static TextStyle brandLabel = headlineMd.copyWith(color: AppColors.primary);

  static TextStyle authInputLabel = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurfaceVariant,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static TextStyle authLink = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static TextStyle authDividerLabel = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.outlineVariant,
    height: 16 / 12,
    letterSpacing: 1.2,
  );

  static TextStyle authScreenTitle = headlineLgMobile;
  static TextStyle authScreenSubtitle = bodyMd;

  static TextStyle homeGreeting = labelSm.copyWith(
    color: AppColors.onSurfaceVariant,
    fontWeight: FontWeight.w500,
  );

  static TextStyle homeUserName = titleLg.copyWith(color: AppColors.onSurface);

  static TextStyle sectionTitle = headlineMd.copyWith(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
  );

  static TextStyle sectionAction = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static TextStyle coachName = titleLg.copyWith(color: AppColors.onSurface);

  static TextStyle coachSpecialty = bodyMd;

  static TextStyle coachHeadline = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
    height: 22 / 16,
  );

  static TextStyle coachPrice = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    height: 28 / 20,
  );

  static TextStyle coachPriceUnit = labelSm.copyWith(color: AppColors.outline);

  static TextStyle marketplaceStat = TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onPrimaryContainer,
    height: 18 / 13,
  );

  static TextStyle offerBadge = TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.onTertiary,
    letterSpacing: 1.2,
    height: 16 / 11,
  );

  static TextStyle searchHint = bodyMd.copyWith(color: AppColors.outline);

  static TextStyle filterChip = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onPrimaryContainer,
    height: 20 / 14,
  );

  static TextStyle resultsCount = headlineLgMobile.copyWith(fontSize: 26.sp);

  static TextStyle resultsSubtitle = bodyMd;

  static TextStyle notificationsSectionLabel = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurfaceVariant,
    height: 20 / 14,
    letterSpacing: 0.7,
  );
}
