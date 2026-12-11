import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/rtl_mirror.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthTopBar extends StatelessWidget {
  const AuthTopBar({
    super.key,
    this.showBackButton = false,
    this.showLanguage = true,
    this.onBack,
    this.trailing,
  });

  final bool showBackButton;
  final bool showLanguage;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.8),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (showBackButton) ...[
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onBack ?? () => context.pop(),
                  borderRadius: BorderRadius.circular(999.r),
                  child: SizedBox(
                    width: 40.w,
                    height: 40.w,
                    child: Center(
                      child: RtlMirror(
                        child: AuthIcon(
                          assetPath: AuthAssets.back,
                          width: 16.w,
                          height: 16.w,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
            ],
            Text('FitLink', style: Styles.brandLabel),
            const Spacer(),
            if (trailing != null)
              trailing!
            else if (showLanguage)
              _LanguageChip(onTap: () {}),
          ],
        ),
      ),
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AuthIcon(
                assetPath: AuthAssets.globe,
                width: 16.w,
                height: 16.w,
                color: AppColors.onSurfaceVariant,
              ),
              SizedBox(width: 4.w),
              Text(
                'English',
                style: Styles.labelLg.copyWith(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
