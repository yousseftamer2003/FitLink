import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  UserRole? _selectedRole;

  void _openRegister() {
    final role = _selectedRole;
    if (role == null) return;

    if (role == UserRole.coach) {
      context.pushNamed(Routes.registerCoach, arguments: role);
      return;
    }

    context.pushNamed(Routes.register, arguments: role);
  }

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
                context.l10n.roleChoosePath,
                style: Styles.onboardingTitle,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              Text(
                context.l10n.roleQuestion,
                style: Styles.onboardingSubtitle,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),
              _RoleCard(
                icon: Icons.person_search_rounded,
                title: context.l10n.roleClientTitle,
                subtitle: context.l10n.roleClientSubtitle,
                color: AppColors.primary,
                isSelected: _selectedRole == UserRole.user,
                onTap: () => setState(() => _selectedRole = UserRole.user),
              ),
              SizedBox(height: 16.h),
              _RoleCard(
                icon: Icons.sports_rounded,
                title: context.l10n.roleCoachTitle,
                subtitle: context.l10n.roleCoachSubtitle,
                color: AppColors.tertiaryContainer,
                isSelected: _selectedRole == UserRole.coach,
                onTap: () => setState(() => _selectedRole = UserRole.coach),
              ),
              const Spacer(),
              PrimaryButton(
                enabled: _selectedRole != null,
                onPressed: _openRegister,
                label: context.l10n.roleContinue,
                icon: Icons.arrow_forward_ios_rounded,
              ),
              SizedBox(height: 16.h),
              AuthLinkText(
                prefix: context.l10n.authAlreadyHaveAccount,
                link: context.l10n.authLogin,
                onLinkTap: () {
                  if (Navigator.of(context).canPop()) {
                    context.pop();
                    return;
                  }
                  context.pushReplacementNamed(Routes.login);
                },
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
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool isSelected;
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
            color: isSelected
                ? color.withValues(alpha: 0.08)
                : AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: isSelected ? color : AppColors.outlineVariant,
              width: isSelected ? 2 : 1,
            ),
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
                isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
                color: isSelected ? color : AppColors.outline,
                size: 22.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
