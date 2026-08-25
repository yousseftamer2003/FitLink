import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompactOfferBanner extends StatelessWidget {
  const CompactOfferBanner({super.key, this.onClaim});

  final VoidCallback? onClaim;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onClaim,
        borderRadius: BorderRadius.circular(16.r),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.tertiaryContainer.withValues(alpha: 0.15),
                AppColors.onTertiaryFixedVariant.withValues(alpha: 0.08),
              ],
            ),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: AppColors.tertiary.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.tertiary,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text('20% OFF', style: Styles.offerBadge),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'First month with a Pro coach',
                      style: Styles.textWeight600.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.onTertiaryFixed,
                      ),
                    ),
                    Text(
                      'Limited time — tap to claim',
                      style: Styles.labelSm.copyWith(
                        color: AppColors.onTertiaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.sp,
                color: AppColors.tertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
