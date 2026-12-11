import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/widgets/app_image.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/rtl_mirror.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:fitlink_user/features/profile/domain/models/user_profile_model.dart';
import 'package:fitlink_user/features/profile/presentation/constants/profile_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

class ProfileHeroCard extends StatelessWidget {
  const ProfileHeroCard({
    super.key,
    required this.profile,
    required this.onEditPhoto,
  });

  final UserProfileModel profile;
  final VoidCallback onEditPhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(25.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            width: 96.w,
            height: 96.w,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 96.w,
                  height: 96.w,
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryContainer,
                      width: 4,
                    ),
                  ),
                  child: ClipOval(
                    child: profile.avatarAsset != null
                        ? AppImage(
                            profile.avatarAsset!,
                            width: 88.w,
                            height: 88.w,
                            fit: BoxFit.cover,
                          )
                        : ColoredBox(
                            color: AppColors.surfaceContainerHigh,
                            child: Icon(
                              Icons.person_rounded,
                              size: 40.sp,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                  ),
                ),
                Positioned(
                  right: -12.w,
                  bottom: -12.w,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onEditPhoto,
                      customBorder: const CircleBorder(),
                      child: SizedBox(
                        width: 48.w,
                        height: 48.w,
                        child: Center(
                          child: Ink(
                            width: 24.w,
                            height: 24.w,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.surfaceContainerLowest,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                ProfileAssets.editPencil,
                                width: 12.w,
                                height: 12.w,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            profile.fullName,
            textAlign: TextAlign.center,
            style: Styles.headlineLgMobile,
          ),
          SizedBox(height: 8.h),
          Text(
            profile.bio,
            textAlign: TextAlign.center,
            style: Styles.bodyMd,
          ),
          SizedBox(height: 16.h),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 4.w,
            runSpacing: 8.h,
            children: profile.badges
                .map((badge) => ProfileStatusChip(badge: badge))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class ProfileStatusChip extends StatelessWidget {
  const ProfileStatusChip({super.key, required this.badge});

  final ProfileBadge badge;

  @override
  Widget build(BuildContext context) {
    final isPrimary = badge.kind == ProfileBadgeKind.primary;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isPrimary
            ? AppColors.primaryContainer.withValues(alpha: 0.2)
            : AppColors.tertiaryContainer.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        badge.label.isEmpty ? context.l10n.profileMember : badge.label,
        style: Styles.labelSm.copyWith(
          color: isPrimary
              ? AppColors.onPrimaryContainer
              : AppColors.onTertiaryContainer,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class ProfileStatsGrid extends StatelessWidget {
  const ProfileStatsGrid({super.key, required this.profile});

  final UserProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ProfileStatCard(
                iconPath: ProfileAssets.statPlans,
                iconWidth: 44.w,
                iconHeight: 50.h,
                value: '${profile.activePlans}',
                label: context.l10n.pwActivePlans,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: ProfileStatCard(
                iconPath: ProfileAssets.statWorkouts,
                iconWidth: 46.w,
                iconHeight: 42.h,
                value: '${profile.workoutsDone}',
                label: context.l10n.pwWorkoutsDone,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        ProfileStatCard(
          iconPath: ProfileAssets.statTime,
          iconWidth: 42.w,
          iconHeight: 51.h,
          value: '${profile.trainingHours}h',
          label: context.l10n.pwTrainingTime,
        ),
      ],
    );
  }
}

class ProfileStatCard extends StatelessWidget {
  const ProfileStatCard({
    super.key,
    required this.iconPath,
    required this.iconWidth,
    required this.iconHeight,
    required this.value,
    required this.label,
  });

  final String iconPath;
  final double iconWidth;
  final double iconHeight;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(17.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          SizedBox(
            width: iconWidth,
            height: iconHeight,
            child: SvgPicture.asset(
              iconPath,
              width: iconWidth,
              height: iconHeight,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: Styles.headlineMd),
                Text(label, style: Styles.labelSm),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileSettingsCard extends StatelessWidget {
  const ProfileSettingsCard({
    super.key,
    required this.children,
  });

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 17.h),
            child: Text(context.l10n.pwAccountSettings, style: Styles.titleLg),
          ),
          Divider(
            height: 1.h,
            color: AppColors.outlineVariant.withValues(alpha: 0.5),
          ),
          ...children,
        ],
      ),
    );
  }
}

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    super.key,
    this.iconPath,
    this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
    this.showDivider = true,
    this.showUnreadDot = false,
  }) : assert(iconPath != null || icon != null);

  final String? iconPath;
  final IconData? icon;
  final String label;
  final VoidCallback onTap;
  final Widget? trailing;
  final bool showDivider;
  final bool showUnreadDot;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showDivider)
          Divider(
            height: 1.h,
            color: AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Row(
                children: [
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainer,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: icon != null
                        ? Icon(icon, size: 18.w, color: AppColors.primary)
                        : SvgPicture.asset(
                            iconPath!,
                            width: 18.w,
                            height: 18.w,
                          ),
                  ),
                  SizedBox(width: 24.w),
                  Expanded(
                    child: Text(
                      label,
                      style: Styles.bodyLg.copyWith(color: AppColors.onSurface),
                    ),
                  ),
                  if (trailing != null) ...[
                    trailing!,
                    SizedBox(width: 8.w),
                  ],
                  if (showUnreadDot) ...[
                    Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 8.w),
                  ],
                  SizedBox(
                    width: 8.w,
                    height: 12.h,
                    child: RtlMirror(
                      child: SvgPicture.asset(
                        ProfileAssets.chevron,
                        width: 8.w,
                        height: 12.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(20.r),
        child: Ink(
          height: 62.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: AppColors.error.withValues(alpha: 0.2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                ProfileAssets.logout,
                width: 18.w,
                height: 18.w,
              ),
              SizedBox(width: 8.w),
              Text(
                context.l10n.profileLogout,
                style: Styles.titleLg.copyWith(color: AppColors.error),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileFormField extends StatelessWidget {
  const ProfileFormField({
    super.key,
    required this.label,
    required this.controller,
    this.suffixIconPath,
    this.keyboardType,
    this.maxLines = 1,
    this.maxLength,
    this.showCounter = false,
  });

  final String label;
  final TextEditingController controller;
  final String? suffixIconPath;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? maxLength;
  final bool showCounter;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 4.h),
          child: Text(label, style: Styles.authInputLabel),
        ),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          maxLength: maxLength,
          style: Styles.bodyMd.copyWith(color: AppColors.onSurface),
          decoration: InputDecoration(
            counterText: showCounter ? null : '',
            filled: true,
            fillColor: AppColors.surfaceContainerLowest,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 17.w,
              vertical: 18.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.5,
              ),
            ),
            suffixIcon: suffixIconPath != null
                ? Padding(
                    padding: EdgeInsets.all(16.w),
                    child: AuthIcon(
                      assetPath: suffixIconPath!,
                      width: 16.w,
                      height: 16.w,
                      color: AppColors.outline.withValues(alpha: 0.5),
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
