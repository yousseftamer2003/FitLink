import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AuthBackground(
        style: AuthBackgroundStyle.register,
        child: Column(
          children: [
            AuthTopBar(
              showBackButton: true,
              showLanguage: false,
              onBack: () => context.pop(),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
                child: AuthCard(
                  borderRadius: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Create Account', style: Styles.authScreenTitle),
                      SizedBox(height: 4.h),
                      Text(
                        'Join the premier fitness community.',
                        style: Styles.authScreenSubtitle,
                      ),
                      SizedBox(height: 24.h),
                      AuthTextField(
                        label: 'Full Name',
                        hint: 'John Doe',
                        fillColor: AppColors.surfaceContainerLowest,
                        height: 52,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: 'Email',
                        hint: 'example@fitlink.com',
                        fillColor: AppColors.surfaceContainerLowest,
                        height: 52,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 16.h),
                      _PhoneNumberRow(),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: 'Password',
                        hint: '••••••••',
                        fillColor: AppColors.surfaceContainerLowest,
                        height: 52,
                        obscureText: true,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: 'Confirm Password',
                        hint: '••••••••',
                        fillColor: AppColors.surfaceContainerLowest,
                        height: 52,
                        obscureText: true,
                      ),
                      SizedBox(height: 16.h),
                      AuthDropdownField(
                        label: 'Country',
                        value: 'United Arab Emirates',
                        suffixIconPath: null,
                        onTap: () {},
                      ),
                      SizedBox(height: 16.h),
                      AuthDropdownField(
                        label: 'Language Preference',
                        value: 'English',
                        onTap: () {},
                      ),
                      SizedBox(height: 16.h),
                      _TermsCheckbox(),
                      SizedBox(height: 16.h),
                      AuthPrimaryButton(
                        label: 'Register',
                        onPressed: () {
                          context.pushNamed(Routes.verifyCode);
                        },
                      ),
                      SizedBox(height: 24.h),
                      Divider(
                        color: AppColors.outlineVariant.withValues(alpha: 0.3),
                      ),
                      SizedBox(height: 24.h),
                      AuthLinkText(
                        prefix: 'Already have an account? ',
                        link: 'Login',
                        onLinkTap: () {
                          context.pushReplacementNamed(Routes.login);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // const AuthLanguageFooter(),
          ],
        ),
      ),
    );
  }
}

class _PhoneNumberRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 4.h),
          child: Text('Phone Number', style: Styles.authInputLabel),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(12.r),
                child: Ink(
                  width: 100.w,
                  height: 52.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '+971',
                          style: Styles.bodyMd.copyWith(
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.outline,
                        size: 18.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: AuthTextField(
                label: '',
                hint: '50 123 4567',
                fillColor: AppColors.surfaceContainerLowest,
                height: 52,
                keyboardType: TextInputType.phone,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 16.w,
          height: 16.w,
          margin: EdgeInsets.only(top: 4.h),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(4.r),
            border: Border.all(color: AppColors.outlineVariant),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: Styles.labelSm.copyWith(height: 1.6),
              children: [
                const TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms & Conditions',
                  style: Styles.authLink.copyWith(fontSize: 12.sp),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: Styles.authLink.copyWith(fontSize: 12.sp),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
                const TextSpan(text: ' of FitLink.'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
