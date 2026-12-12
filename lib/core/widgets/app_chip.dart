import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Pill chip with two variants: on the deep green band (glass) and on light
/// surfaces (solid).
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.onBand = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool onBand;

  @override
  Widget build(BuildContext context) {
    final (bg, border, fg) = onBand
        ? selected
              ? (Colors.white, Colors.white, AppColors.primary)
              : (AppColors.glassFill, AppColors.glassBorder, AppColors.onBand)
        : selected
        ? (AppColors.primary, AppColors.primary, AppColors.onPrimary)
        : (
            AppColors.surfaceContainerHigh,
            Colors.transparent,
            AppColors.onSurfaceVariant,
          );
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999.r),
          child: Container(
            height: 48.h,
            constraints: BoxConstraints(minHeight: 48.h),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(999.r),
              border: Border.all(color: border),
            ),
            child: Text(
              label,
              style: Styles.bodyMd.copyWith(
                color: fg,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
