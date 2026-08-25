import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 48.h),
              Text(
                'Choose Your Path',
                style: Styles.onboardingTitle,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              Text(
                'How would you like to use FitLink?',
                style: Styles.onboardingSubtitle,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),
              _RoleCard(
                icon: Icons.person_search_rounded,
                title: 'I am a Client',
                subtitle: 'Find a coach and start training.',
                color: AppColors.primary,
                onTap: () {
                  context.pushNamed(Routes.home);
                },
              ),
              SizedBox(height: 16.h),
              _RoleCard(
                icon: Icons.sports_rounded,
                title: 'I am a Coach',
                subtitle: 'Manage clients and grow your business.',
                color: AppColors.tertiaryContainer,
                onTap: () {},
              ),
              const Spacer(),
              PrimaryButton(
                onPressed: () {
                  context.pushNamed(Routes.login);
                },
                label: 'Continue',
                icon: Icons.arrow_forward_ios_rounded,
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Ink(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: AppColors.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: AppColors.onSurface.withValues(alpha: 0.05),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 56.w,
                height: 56.w,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Icon(icon, color: color, size: 28.sp),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Styles.bodyLg.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(subtitle, style: Styles.featureSubtitle),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.outline,
                size: 16.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
