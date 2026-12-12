import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

enum CoachTab { home, plans, requests, profile }

class CoachBottomNavBar extends StatelessWidget {
  const CoachBottomNavBar({
    super.key,
    required this.currentTab,
    required this.onTabSelected,
    this.requestBadge = 0,
  });

  final CoachTab currentTab;
  final ValueChanged<CoachTab> onTabSelected;
  final int requestBadge;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24006E2F),
            blurRadius: 30,
            offset: Offset(0, -12),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.dashboard_rounded,
                label: context.l10n.navHome,
                isActive: currentTab == CoachTab.home,
                onTap: () => onTabSelected(CoachTab.home),
              ),
              _NavItem(
                icon: Icons.fitness_center_rounded,
                label: context.l10n.hsPlans,
                isActive: currentTab == CoachTab.plans,
                onTap: () => onTabSelected(CoachTab.plans),
              ),
              _NavItem(
                icon: Icons.inbox_rounded,
                label: context.l10n.navSubs,
                isActive: currentTab == CoachTab.requests,
                badge: requestBadge,
                onTap: () => onTabSelected(CoachTab.requests),
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                label: context.l10n.navProfile,
                isActive: currentTab == CoachTab.profile,
                onTap: () => onTabSelected(CoachTab.profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badge = 0,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primary : AppColors.secondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: 64.w, minHeight: 48.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primaryContainer.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(icon, color: color, size: 22.sp),
                  if (badge > 0)
                    Positioned(
                      right: -8.w,
                      top: -4.h,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5.w,
                          vertical: 1.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.tertiary,
                          borderRadius: BorderRadius.circular(999.r),
                        ),
                        child: Text(
                          badge > 9 ? '9+' : '$badge',
                          style: Styles.labelSm.copyWith(
                            color: AppColors.onTertiary,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 2.h),
              Text(
                label,
                style: Styles.labelSm.copyWith(
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
