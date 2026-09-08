import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.backgroundColor = AppColors.primary,
    this.isExpanded = true,
    this.enabled = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final Color backgroundColor;
  final bool isExpanded;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final color = enabled ? backgroundColor : AppColors.outlineVariant;
    final child = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onPressed : null,
        borderRadius: BorderRadius.circular(16.r),
        child: Ink(
          height: 56.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: enabled
                ? [
                    BoxShadow(
                      color: backgroundColor.withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : const [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
            children: [
              Text(label, style: Styles.buttonLabel),
              if (icon != null) ...[
                SizedBox(width: 8.w),
                Icon(icon, color: AppColors.onPrimary, size: 20.sp),
              ],
            ],
          ),
        ),
      ),
    );

    return isExpanded ? SizedBox(width: double.infinity, child: child) : child;
  }
}
