import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class FeaturedCoachCard extends StatelessWidget {
  const FeaturedCoachCard({
    super.key,
    required this.coach,
    this.onBook,
    this.onTap,
  });

  final CoachModel coach;
  final VoidCallback? onBook;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Ink(
          width: 280.w,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: AppColors.onSurface.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Stack(
                  children: [
                    _CoachImagePlaceholder(name: coach.name),
                    Positioned(
                      top: 8.h,
                      right: 8.w,
                      child: _RatingBadge(rating: coach.rating),
                    ),
                    if (coach.isVerified)
                      Positioned(
                        top: 8.h,
                        left: 8.w,
                        child: _VerifiedBadge(),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(coach.name, style: Styles.coachName),
              ),
              SizedBox(height: 4.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  context.l10n.fcSpecialist(context.specializationJoined(coach.specialty)),
                  style: Styles.coachSpecialty,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                child: Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '\$${coach.pricePerHour.toInt()}',
                            style: Styles.coachPrice,
                          ),
                          TextSpan(text: '/hr', style: Styles.coachPriceUnit),
                        ],
                      ),
                    ),
                    const Spacer(),
                    _BookButton(onPressed: onBook),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoachImagePlaceholder extends StatelessWidget {
  const _CoachImagePlaceholder({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 192.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surfaceContainerHigh,
            AppColors.primary.withValues(alpha: 0.35),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_rounded,
            size: 48.sp,
            color: AppColors.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          SizedBox(height: 4.h),
          Text(
            context.l10n.fcPhotoPlaceholder,
            style: Styles.labelSm.copyWith(
              color: AppColors.onSurfaceVariant.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 12.sp, color: AppColors.onPrimaryContainer),
          SizedBox(width: 2.w),
          Text(
            rating.toStringAsFixed(1),
            style: Styles.labelSm.copyWith(
              color: AppColors.onPrimaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _VerifiedBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_rounded, size: 12.sp, color: AppColors.onPrimary),
          SizedBox(width: 4.w),
          Text(
            context.l10n.mccVerified,
            style: Styles.labelSm.copyWith(
              color: AppColors.onPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }
}

class _BookButton extends StatelessWidget {
  const _BookButton({this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12.r),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            context.l10n.fcBookNow,
            style: Styles.labelLg.copyWith(fontSize: 13.sp),
          ),
        ),
      ),
    );
  }
}
