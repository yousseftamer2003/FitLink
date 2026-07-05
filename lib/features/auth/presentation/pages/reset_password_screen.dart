import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_form_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AuthBackground(
        style: AuthBackgroundStyle.resetPassword,
        child: Column(
          children: [
            AuthTopBar(
              showBackButton: true,
              showLanguage: false,
              onBack: () => Navigator.maybePop(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 32.h, 16.w, 16.h),
                child: Column(
                  children: [
                    Container(
                      width: 64.w,
                      height: 64.w,
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer,
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.onSurface.withValues(alpha: 0.05),
                            blurRadius: 1,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AuthAssets.resetIcon,
                          width: 27.w,
                          height: 27.w,
                          colorFilter: const ColorFilter.mode(
                            AppColors.onSurface,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Reset Password',
                      style: Styles.authScreenTitle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Your new password must be different\nfrom previous ones.',
                      style: Styles.authScreenSubtitle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 32.h),
                    AuthCard(
                      borderRadius: 12,
                      child: Column(
                        children: [
                          AuthTextField(
                            label: 'New Password',
                            hint: '••••••••',
                            suffixIconPath: AuthAssets.eye,
                            obscureText: true,
                            fillColor: AppColors.surfaceContainerLowest,
                          ),
                          SizedBox(height: 24.h),
                          AuthTextField(
                            label: 'Confirm New Password',
                            hint: '••••••••',
                            suffixIconPath: AuthAssets.eye,
                            obscureText: true,
                            fillColor: AppColors.surfaceContainerLowest,
                          ),
                          SizedBox(height: 24.h),
                          const PasswordGuidelines(),
                          SizedBox(height: 24.h),
                          AuthPrimaryButton(
                            label: 'Reset Password',
                            onPressed: () {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                '/login',
                                (_) => false,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const AuthLanguageFooter(),
          ],
        ),
      ),
    );
  }
}
