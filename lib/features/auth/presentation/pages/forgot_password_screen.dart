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

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AuthBackground(
        style: AuthBackgroundStyle.forgotPassword,
        child: Column(
          children: [
            AuthTopBar(
              showLanguage: false,
              trailing: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => Navigator.maybePop(context),
                  borderRadius: BorderRadius.circular(999.r),
                  child: SizedBox(
                    width: 40.w,
                    height: 40.w,
                    child: Center(
                      child: SvgPicture.asset(
                        AuthAssets.back,
                        width: 16.w,
                        height: 16.w,
                        colorFilter: const ColorFilter.mode(
                          AppColors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    SizedBox(height: 32.h),
                    AuthIllustrationIcon(iconPath: AuthAssets.resetLock),
                    SizedBox(height: 32.h),
                    Text(
                      'Forgot Password?',
                      style: Styles.authScreenTitle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'No worries! Enter your email and\nwe\'ll send you a reset link.',
                      style: Styles.authScreenSubtitle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 32.h),
                    AuthCard(
                      borderRadius: 12,
                      child: Column(
                        children: [
                          AuthTextField(
                            label: 'Email Address',
                            hint: 'e.g. coach.ahmed@example.com',
                            prefixIconPath: AuthAssets.mail,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 24.h),
                          AuthPrimaryButton(
                            label: 'Send Link',
                            onPressed: () {
                              Navigator.of(context)
                                  .pushNamed('/otp-verification');
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushReplacementNamed('/login');
                        },
                        borderRadius: BorderRadius.circular(8.r),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                AuthAssets.back,
                                width: 12.w,
                                height: 12.w,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.primary,
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Text('Back to Login', style: Styles.authLink),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
