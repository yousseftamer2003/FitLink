import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OtpInputRow extends StatelessWidget {
  const OtpInputRow({super.key, this.focusedIndex = 0});

  final int focusedIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(4, (index) {
        final isFocused = index == focusedIndex;
        return Container(
          width: 64.w,
          height: 80.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isFocused ? AppColors.primary : AppColors.outlineVariant,
              width: isFocused ? 1.5 : 1,
            ),
          ),
          child: isFocused
              ? Container(
                  width: 2.w,
                  height: 28.h,
                  color: AppColors.primary,
                )
              : null,
        );
      }),
    );
  }
}

class PasswordGuidelines extends StatelessWidget {
  const PasswordGuidelines({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          _GuidelineRow(
            iconPath: AuthAssets.checkCircle,
            text: 'At least 8 characters',
            isMet: true,
          ),
          SizedBox(height: 4.h),
          _GuidelineRow(
            iconPath: AuthAssets.circleOutline,
            text: 'One uppercase letter & one number',
            isMet: false,
          ),
        ],
      ),
    );
  }
}

class _GuidelineRow extends StatelessWidget {
  const _GuidelineRow({
    required this.iconPath,
    required this.text,
    required this.isMet,
  });

  final String iconPath;
  final String text;
  final bool isMet;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          iconPath,
          width: 13.w,
          height: 13.w,
          colorFilter: ColorFilter.mode(
            isMet ? AppColors.primary : AppColors.outline,
            BlendMode.srcIn,
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          text,
          style: Styles.labelSm.copyWith(
            color: AppColors.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class AuthIllustrationIcon extends StatelessWidget {
  const AuthIllustrationIcon({
    super.key,
    required this.iconPath,
    this.size = 96,
    this.innerSize = 64,
    this.iconSize = 40,
  });

  final String iconPath;
  final double size;
  final double innerSize;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size.w,
          height: size.w,
          decoration: BoxDecoration(
            color: AppColors.primaryContainer.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: innerSize.w,
              height: innerSize.w,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: iconSize.w,
                  height: iconSize.w,
                  colorFilter: const ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -16.h,
          left: -16.w,
          child: Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.inversePrimary.withValues(alpha: 0.15),
            ),
          ),
        ),
      ],
    );
  }
}
