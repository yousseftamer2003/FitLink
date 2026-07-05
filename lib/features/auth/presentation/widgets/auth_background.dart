import 'dart:ui';

import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AuthBackgroundStyle { login, register, forgotPassword, otp, resetPassword }

class AuthBackground extends StatelessWidget {
  const AuthBackground({
    super.key,
    this.style = AuthBackgroundStyle.login,
    required this.child,
  });

  final AuthBackgroundStyle style;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: AppColors.background)),
        ..._buildDecorations(),
        child,
      ],
    );
  }

  List<Widget> _buildDecorations() {
    switch (style) {
      case AuthBackgroundStyle.login:
        return [
          Positioned(
            top: -67.h,
            right: -39.w,
            child: _blurCircle(
              size: 500.w,
              color: AppColors.primaryContainer.withValues(alpha: 0.2),
              blur: 50,
            ),
          ),
          Positioned(
            bottom: -67.h,
            left: -39.w,
            child: _blurCircle(
              size: 600.w,
              color: AppColors.secondaryContainer.withValues(alpha: 0.3),
              blur: 60,
            ),
          ),
        ];
      case AuthBackgroundStyle.register:
        return [
          Positioned(
            top: 222.h,
            right: -16.w,
            child: _blurCircle(
              size: 256.w,
              color: AppColors.primaryContainer.withValues(alpha: 0.2),
              blur: 50,
            ),
          ),
          Positioned(
            bottom: 222.h,
            left: -16.w,
            child: _blurCircle(
              size: 320.w,
              color: AppColors.secondaryContainer.withValues(alpha: 0.3),
              blur: 60,
            ),
          ),
        ];
      case AuthBackgroundStyle.forgotPassword:
        return [
          Positioned(
            top: -88.h,
            right: -39.w,
            child: _blurCircle(
              width: 195.w,
              height: 442.h,
              color: AppColors.inversePrimary.withValues(alpha: 0.4),
              blur: 60,
            ),
          ),
          Positioned(
            bottom: -88.h,
            left: -39.w,
            child: _blurCircle(
              width: 195.w,
              height: 442.h,
              color: const Color(0xFFD9E3F6).withValues(alpha: 0.4),
              blur: 60,
            ),
          ),
        ];
      case AuthBackgroundStyle.otp:
        return [
          Positioned(
            top: 0,
            left: 0,
            child: Opacity(
              opacity: 0.3,
              child: Container(
                width: 200.w,
                height: 200.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primaryContainer.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Container(
                    width: 140.w,
                    height: 140.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primaryContainer.withValues(alpha: 0.25),
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ];
      case AuthBackgroundStyle.resetPassword:
        return [
          Positioned(
            top: -88.h,
            right: -19.w,
            child: _blurCircle(
              size: 500.w,
              color: AppColors.primary.withValues(alpha: 0.1),
              blur: 50,
            ),
          ),
          Positioned(
            bottom: -88.h,
            left: -19.w,
            child: _blurCircle(
              size: 400.w,
              color: AppColors.tertiaryContainer.withValues(alpha: 0.1),
              blur: 40,
            ),
          ),
        ];
    }
  }

  Widget _blurCircle({
    double? size,
    double? width,
    double? height,
    required Color color,
    required double blur,
  }) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: blur / 10, sigmaY: blur / 10),
      child: Container(
        width: width ?? size,
        height: height ?? size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
