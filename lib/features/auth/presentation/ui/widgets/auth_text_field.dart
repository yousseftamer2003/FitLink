import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.prefixIconPath,
    this.suffixIconPath,
    this.onSuffixTap,
    this.onTap,
    this.obscureText = false,
    this.readOnly = false,
    this.labelTrailing,
    this.fillColor = AppColors.surfaceContainerLow,
    this.height = 56,
    this.keyboardType,
  });

  final String label;
  final String? hint;
  final TextEditingController? controller;
  final String? prefixIconPath;
  final String? suffixIconPath;
  final VoidCallback? onSuffixTap;
  final VoidCallback? onTap;
  final bool obscureText;
  final bool readOnly;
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
                      Expanded(
                        child: Text(label, style: Styles.authInputLabel),
                      ),
                      labelTrailing!,
                    ],
                  )
                : Text(label, style: Styles.authInputLabel),
          ),
        SizedBox(
          height: height.h,
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            readOnly: readOnly,
            onTap: onTap,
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
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
              prefixIcon: prefixIconPath != null
                  ? AuthIcon(
                      assetPath: prefixIconPath!,
                      width: 20.w,
                      height: 20.w,
                      color: AppColors.outline.withValues(alpha: 0.8),
                    )
                  : null,
              prefixIconConstraints: BoxConstraints(
                minWidth: 20.w,
                minHeight: 20.h,
              ),
              suffixIcon: suffixIconPath != null
                  ? IconButton(
                      onPressed: onSuffixTap,
                      icon: AuthIcon(
                        assetPath: suffixIconPath!,
                        width: 22.w,
                        height: 15.h,
                        color: AppColors.outline.withValues(alpha: 0.8),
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
    this.value,
    this.hint,
    this.suffixIconPath,
    this.onTap,
  });

  final String label;
  final String? value;
  final String? hint;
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
                      value ?? hint ?? '',
                      style: Styles.bodyMd.copyWith(
                        color: value == null
                            ? AppColors.outline.withValues(alpha: 0.7)
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                  if (suffixIconPath != null)
                    AuthIcon(
                      assetPath: suffixIconPath!,
                      width: 16.w,
                      height: 16.w,
                      color: AppColors.outline.withValues(alpha: 0.8),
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
