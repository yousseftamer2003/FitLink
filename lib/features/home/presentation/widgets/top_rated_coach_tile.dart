import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class TopRatedCoachTile extends StatelessWidget {
  const TopRatedCoachTile({
    super.key,
    required this.coach,
    this.onTap,
  });

  final CoachModel coach;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Ink(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: AppColors.onSurface.withValues(alpha: 0.05),
                blurRadius: 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              _AvatarPlaceholder(name: coach.name),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            coach.name,
                            style: Styles.coachName.copyWith(fontSize: 18.sp),
                          ),
                        ),
                        Icon(Icons.star_rounded, color: AppColors.tertiaryContainer, size: 18.sp),
                        SizedBox(width: 4.w),
                        Text(
                          coach.rating.toStringAsFixed(1),
                          style: Styles.textWeight600.copyWith(fontSize: 15.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(context.specializationJoined(coach.specialty), style: Styles.coachSpecialty),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        Text(
                          '\$${coach.pricePerHour.toInt()}/hr',
                          style: Styles.coachPrice.copyWith(fontSize: 16.sp),
                        ),
                        SizedBox(width: 8.w),
                        if (coach.isVerified)
                          Icon(Icons.verified_rounded, size: 14.sp, color: AppColors.primary),
                        if (coach.isTopRated) ...[
                          SizedBox(width: 6.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: AppColors.tertiaryContainer.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              context.l10n.mccTopRated,
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.tertiary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.primary,
                size: 24.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AvatarPlaceholder extends StatelessWidget {
  const _AvatarPlaceholder({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64.w,
      height: 64.w,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Icon(
        Icons.person_rounded,
        size: 32.sp,
        color: AppColors.onSurfaceVariant.withValues(alpha: 0.5),
      ),
    );
  }
}
