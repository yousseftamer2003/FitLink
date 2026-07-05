import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AuthBackground(
        style: AuthBackgroundStyle.login,
        child: Column(
          children: [
            const AuthTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 358.w),
                    child: AuthCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Welcome Back', style: Styles.authScreenTitle),
                          SizedBox(height: 4.h),
                          Text(
                            'Sign in to continue your journey.',
                            style: Styles.authScreenSubtitle,
                          ),
                          SizedBox(height: 32.h),
                          AuthTextField(
                            label: 'Email Address',
                            hint: 'name@example.com',
                            prefixIconPath: AuthAssets.mail,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 24.h),
                          AuthTextField(
                            label: 'Password',
                            hint: '••••••••',
                            prefixIconPath: AuthAssets.lock,
                            suffixIconPath: AuthAssets.eye,
                            obscureText: true,
                            labelTrailing: GestureDetector(
                              onTap: () {
                                Navigator.of(context)
                                    .pushNamed('/forgot-password');
                              },
                              child: Text(
                                'Forgot Password?',
                                style: Styles.authLink,
                              ),
                            ),
                          ),
                          SizedBox(height: 24.h),
                          AuthPrimaryButton(
                            label: 'Sign In',
                            onPressed: () {},
                          ),
                          SizedBox(height: 32.h),
                          const AuthDivider(),
                          SizedBox(height: 32.h),
                          const SocialLoginButton(),
                          SizedBox(height: 16.h),
                          AuthLinkText(
                            prefix: "Don't have an account? ",
                            link: 'Register',
                            onLinkTap: () {
                              Navigator.of(context).pushNamed('/register');
                            },
                          ),
                        ],
                      ),
                    ),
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
