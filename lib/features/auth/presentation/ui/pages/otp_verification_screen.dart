import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_form_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_top_bar.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
              onBack: () => context.pop(),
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
                          child: AuthIcon(
                            assetPath: AuthAssets.shield,
                            width: 22.w,
                            height: 22.w,
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        context.l10n.otpTitle,
                        style: Styles.authScreenTitle,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 4.h),
                      Text.rich(
                        TextSpan(
                          style: Styles.authScreenSubtitle,
                          children: [
                            TextSpan(text: context.l10n.otpSentPrefix),
                            const TextSpan(
                              text: '+971 ••••• 4567',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            const TextSpan(text: '.'),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 32.h),
                      const OtpInputRow(focusedIndex: 0),
                      SizedBox(height: 32.h),
                      Text(
                        context.l10n.otpDidntReceive,
                        style: Styles.authScreenSubtitle,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        context.l10n.otpResend(29),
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
                              context.pushNamed(Routes.resetPassword);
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
                                    context.l10n.otpVerify,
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
