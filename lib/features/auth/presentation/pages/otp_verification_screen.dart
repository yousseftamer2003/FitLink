import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_form_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AuthBackground(
        style: AuthBackgroundStyle.otp,
        child: Column(
          children: [
            AuthTopBar(
              showBackButton: true,
              showLanguage: false,
              onBack: () => Navigator.maybePop(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
                child: AuthCard(
                  borderRadius: 20,
                  padding: EdgeInsets.all(32.w),
                  child: Column(
                    children: [
                      Container(
                        width: 64.w,
                        height: 64.w,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AuthAssets.shield,
                            width: 22.w,
                            height: 22.w,
                            colorFilter: const ColorFilter.mode(
                              AppColors.onSurface,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        'Verify Your Number',
                        style: Styles.authScreenTitle,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 4.h),
                      Text.rich(
                        TextSpan(
                          style: Styles.authScreenSubtitle,
                          children: const [
                            TextSpan(text: 'We sent a code to '),
                            TextSpan(
                              text: '+971 ••••• 4567',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            TextSpan(text: '.'),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 32.h),
                      const OtpInputRow(focusedIndex: 0),
                      SizedBox(height: 32.h),
                      Text(
                        "Didn't receive the code?",
                        style: Styles.authScreenSubtitle,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Resend Code in 29s',
                        style: Styles.authScreenSubtitle.copyWith(
                          color: AppColors.outlineVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 32.h),
                      SizedBox(
                        width: double.infinity,
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.of(context)
                                  .pushNamed('/reset-password');
                            },
                            borderRadius: BorderRadius.circular(999.r),
                            child: Ink(
                              height: 56.h,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(999.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.onSurface.withValues(alpha: 0.1),
                                    blurRadius: 15,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Verify Code',
                                    style: Styles.bodyMd.copyWith(
                                      color: AppColors.onPrimary,
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: AppColors.onPrimary,
                                    size: 14.sp,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
