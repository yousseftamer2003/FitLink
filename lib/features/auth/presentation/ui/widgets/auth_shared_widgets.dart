import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

class AuthCard extends StatelessWidget {
  const AuthCard({
    super.key,
    required this.child,
    this.borderRadius = 32,
    this.padding,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsets.all(25.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(borderRadius.r),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.05),
            blurRadius: 25,
            offset: const Offset(0, 20),
          ),
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key, this.label});

  final String? label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.outlineVariant, height: 1.h)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            label ?? context.l10n.authOrContinue,
            style: Styles.authDividerLabel,
          ),
        ),
        Expanded(child: Divider(color: AppColors.outlineVariant, height: 1.h)),
      ],
    );
  }
}

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.borderRadius = 12,
    this.isPill = false,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final double borderRadius;
  final bool isPill;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      label: isLoading ? context.l10n.authPleaseWait : label,
      onPressed: isLoading ? () {} : (onPressed ?? () {}),
      icon: Icons.arrow_forward_rounded,
      backgroundColor: AppColors.primary,
    );
  }
}

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({super.key, this.onPressed, this.isLoading = false});

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : (onPressed ?? () {}),
        borderRadius: BorderRadius.circular(12.r),
        child: Ink(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AuthIcon(
                  assetPath: AuthAssets.google,
                  width: 24.w,
                  height: 24.w,
                ),
                SizedBox(width: 12.w),
                Text(
                  context.l10n.authContinueWithGoogle,
                  style: Styles.authLink.copyWith(color: AppColors.onSurface),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AuthLinkText extends StatelessWidget {
  const AuthLinkText({
    super.key,
    required this.prefix,
    required this.link,
    this.onLinkTap,
  });

  final String prefix;
  final String link;
  final VoidCallback? onLinkTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text.rich(
        TextSpan(
          text: prefix,
          style: Styles.bodyMd,
          children: [
            WidgetSpan(
              child: GestureDetector(
                onTap: onLinkTap,
                child: Text(link, style: Styles.authLink),
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class AuthLanguageFooter extends StatelessWidget {
  const AuthLanguageFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 16.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LanguageOption(
              label: 'English',
              iconPath: AuthAssets.globe,
              isSelected: true,
              onTap: () {},
            ),
            SizedBox(width: 36.w),
            _LanguageOption(
              label: 'العربية',
              iconPath: AuthAssets.translate,
              isSelected: false,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (isSelected) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: BorderRadius.circular(999.r),
            ),
            child: Column(
              children: [
                AuthIcon(
                  assetPath: iconPath,
                  width: 20.w,
                  height: 20.w,
                  color: AppColors.onPrimaryContainer,
                ),
                SizedBox(height: 2.h),
                Text(
                  label,
                  style: Styles.labelSm.copyWith(
                    color: AppColors.onPrimaryContainer,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Column(
            children: [
              AuthIcon(
                assetPath: iconPath,
                width: 20.w,
                height: 20.w,
                color: AppColors.onSurfaceVariant,
              ),
              SizedBox(height: 2.h),
              Text(label, style: Styles.labelSm),
            ],
          ),
        ),
      ),
    );
  }
}
