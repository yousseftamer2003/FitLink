import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PromoBannerCard extends StatelessWidget {
  const PromoBannerCard({super.key});

  static const _promoImage = 'assets/images/promo_image.png';

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 256.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.1),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            _promoImage,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) =>
                const _PromoImageFallback(),
          ),          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.0),
                  Colors.black.withValues(alpha: 0.2),
                  Colors.black.withValues(alpha: 0.8),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "TODAY'S MOTIVATION",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inversePrimary,
                    letterSpacing: 1.4,
                    height: 20 / 14,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '"Success isn\'t always about greatness. It\'s about consistency."',
                  style: Styles.headlineLgMobile.copyWith(
                    color: Colors.white,
                    fontSize: 26.sp,
                    height: 1.25,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '— Dwayne Johnson',
                  style: Styles.bodyMd.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoImageFallback extends StatelessWidget {
  const _PromoImageFallback();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [Color(0xFF1A3A2A), Color(0xFF006E2F)],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.landscape_rounded,
          size: 64.sp,
          color: Colors.white.withValues(alpha: 0.25),
        ),
      ),
    );
  }
}