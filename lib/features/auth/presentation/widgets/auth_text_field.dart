import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.label,
    this.hint,
    this.prefixIconPath,
    this.suffixIconPath,
    this.onSuffixTap,
    this.obscureText = false,
    this.labelTrailing,
    this.fillColor = AppColors.surfaceContainerLow,
    this.height = 56,
    this.keyboardType,
  });

  final String label;
  final String? hint;
  final String? prefixIconPath;
  final String? suffixIconPath;
  final VoidCallback? onSuffixTap;
  final bool obscureText;
  final Widget? labelTrailing;
  final Color fillColor;
  final double height;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(left: 8.w, bottom: 4.h),
            child: labelTrailing != null
                ? Row(
                    children: [
                      Expanded(child: Text(label, style: Styles.authInputLabel)),
                      labelTrailing!,
                    ],
                  )
                : Text(label, style: Styles.authInputLabel),
          ),
        SizedBox(
          height: height.h,
          child: TextField(
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: Styles.bodyMd.copyWith(color: AppColors.onSurface),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: Styles.bodyMd.copyWith(
                color: AppColors.outline.withValues(alpha: 0.7),
              ),
              filled: true,
              fillColor: fillColor,
              contentPadding: EdgeInsets.symmetric(
                horizontal: prefixIconPath != null ? 49.w : 17.w,
                vertical: 18.h,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.outlineVariant),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),
              prefixIcon: prefixIconPath != null
                  ? Padding(
                      padding: EdgeInsets.only(left: 16.w, right: 12.w),
                      child: SvgPicture.asset(
                        prefixIconPath!,
                        width: 20.w,
                        height: 20.w,
                        colorFilter: ColorFilter.mode(
                          AppColors.outline.withValues(alpha: 0.8),
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  : null,
              prefixIconConstraints: BoxConstraints(minWidth: 48.w),
              suffixIcon: suffixIconPath != null
                  ? IconButton(
                      onPressed: onSuffixTap,
                      icon: SvgPicture.asset(
                        suffixIconPath!,
                        width: 22.w,
                        height: 15.h,
                        colorFilter: ColorFilter.mode(
                          AppColors.outline.withValues(alpha: 0.8),
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

class AuthDropdownField extends StatelessWidget {
  const AuthDropdownField({
    super.key,
    required this.label,
    required this.value,
    this.suffixIconPath,
    this.onTap,
  });

  final String label;
  final String value;
  final String? suffixIconPath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(left: 4.w, bottom: 4.h),
            child: Text(label, style: Styles.authInputLabel),
          ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12.r),
            child: Ink(
              height: 52.h,
              padding: EdgeInsets.symmetric(horizontal: 17.w),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      value,
                      style: Styles.bodyMd.copyWith(color: AppColors.onSurface),
                    ),
                  ),
                  if (suffixIconPath != null)
                    SvgPicture.asset(
                      suffixIconPath!,
                      width: 16.w,
                      height: 16.w,
                      colorFilter: ColorFilter.mode(
                        AppColors.outline.withValues(alpha: 0.8),
                        BlendMode.srcIn,
                      ),
                    )
                  else
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppColors.outline,
                      size: 20.sp,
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
