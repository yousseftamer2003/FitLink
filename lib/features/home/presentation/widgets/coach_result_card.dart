import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class CoachResultCard extends StatelessWidget {
  const CoachResultCard({
    super.key,
    required this.coach,
    this.onViewProfile,
    this.onSchedule,
    this.onFavorite,
  });

  final CoachModel coach;
  final VoidCallback? onViewProfile;
  final VoidCallback? onSchedule;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              _HeroPlaceholder(),
              Positioned(
                top: 12.h,
                left: 12.w,
                child: Row(
                  children: [
                    if (coach.isVerified) _StatusChip(label: context.l10n.mccVerified, icon: Icons.verified_rounded),
                    if (coach.isTopRated) ...[
                      SizedBox(width: 6.w),
                      _StatusChip(
                        label: context.l10n.mccTopRated,
                        icon: Icons.star_rounded,
                        isOrange: true,
                      ),
                    ],
                  ],
                ),
              ),
              Positioned(
                top: 12.h,
                right: 12.w,
                child: Material(
                  color: Colors.white.withValues(alpha: 0.85),
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: onFavorite,
                    customBorder: const CircleBorder(),
                    child: Padding(
                      padding: EdgeInsets.all(10.w),
                      child: Icon(
                        Icons.favorite_border_rounded,
                        size: 20.sp,
                        color: AppColors.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(coach.name, style: Styles.coachName),
                    ),
                    Text(
                      '\$${coach.pricePerHour.toInt()}/hr',
                      style: Styles.coachPrice,
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(context.specializationJoined(coach.specialty), style: Styles.coachSpecialty),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: AppColors.tertiaryContainer, size: 18.sp),
                    SizedBox(width: 4.w),
                    Text(
                      context.l10n.crReviews(coach.rating, coach.reviewCount),
                      style: Styles.textWeight500.copyWith(fontSize: 14.sp),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Icon(Icons.language_rounded, size: 16.sp, color: AppColors.outline),
                    SizedBox(width: 6.w),
                    Text(coach.serviceType, style: Styles.labelSm),
                  ],
                ),
                if (coach.headline != null || coach.bio != null) ...[
                  SizedBox(height: 12.h),
                  Text(
                    coach.pitch,
                    style: Styles.coachHeadline.copyWith(fontSize: 15.sp),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onViewProfile,
                          borderRadius: BorderRadius.circular(12.r),
                          child: Ink(
                            height: 48.h,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Center(
                              child: Text(context.l10n.mccViewProfile, style: Styles.labelLg),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onSchedule,
                        borderRadius: BorderRadius.circular(12.r),
                        child: Ink(
                          width: 48.w,
                          height: 48.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColors.primary, width: 1.5),
                          ),
                          child: Icon(
                            Icons.calendar_month_rounded,
                            color: AppColors.primary,
                            size: 22.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surfaceContainer,
            AppColors.primary.withValues(alpha: 0.3),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: 40.sp,
            color: AppColors.onSurfaceVariant.withValues(alpha: 0.4),
          ),
          Text(
            context.l10n.crCoachPhoto,
            style: Styles.labelSm.copyWith(
              color: AppColors.onSurfaceVariant.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.icon,
    this.isOrange = false,
  });

  final String label;
  final IconData icon;
  final bool isOrange;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isOrange ? AppColors.tertiaryContainer : AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12.sp,
            color: isOrange ? AppColors.onTertiaryContainer : AppColors.onPrimaryContainer,
          ),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: isOrange ? AppColors.onTertiaryContainer : AppColors.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
