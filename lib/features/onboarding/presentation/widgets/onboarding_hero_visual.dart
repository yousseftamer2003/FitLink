import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/features/onboarding/domain/onboarding_page_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingHeroVisual extends StatelessWidget {
  const OnboardingHeroVisual({
    super.key,
    required this.page,
    required this.pageIndex,
  });

  final OnboardingPageData page;
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: pageIndex == 1 ? 220.h : 280.h,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          _BackgroundGlow(gradient: page.heroGradient),
          if (page.heroIcons != null) _MultiIconHero(icons: page.heroIcons!),
          if (page.heroIcon != null) _SingleIconHero(
            icon: page.heroIcon!,
            accentColor: page.accentColor,
            pageIndex: pageIndex,
          ),
          if (page.statChips.isNotEmpty)
            Positioned(
              bottom: pageIndex == 0 ? 0 : 12.h,
              left: 0,
              right: 0,
              child: _StatChipsRow(chips: page.statChips),
            ),
        ],
      ),
    );
  }
}

class _BackgroundGlow extends StatelessWidget {
  const _BackgroundGlow({required this.gradient});

  final List<Color> gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
        boxShadow: [
          BoxShadow(
            color: gradient.first.withValues(alpha: 0.35),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30.h,
            right: -20.w,
            child: Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.onPrimary.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -40.h,
            left: -30.w,
            child: Container(
              width: 140.w,
              height: 140.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.onPrimary.withValues(alpha: 0.06),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MultiIconHero extends StatelessWidget {
  const _MultiIconHero({required this.icons});

  final List<IconData> icons;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220.w,
      height: 180.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (var i = 0; i < icons.length; i++)
            Positioned(
              left: i == 0 ? 10.w : null,
              right: i == 2 ? 10.w : null,
              top: i == 1 ? 0 : 40.h,
              bottom: i == 1 ? null : 20.h,
              child: _FloatingIconBubble(
                icon: icons[i],
                size: i == 1 ? 72.w : 56.w,
                delay: i * 120,
              ),
            ),
          Container(
            width: 88.w,
            height: 88.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.onPrimary.withValues(alpha: 0.15),
              border: Border.all(
                color: AppColors.onPrimary.withValues(alpha: 0.25),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.link_rounded,
              color: AppColors.onPrimary,
              size: 40.sp,
            ),
          ),
        ],
      ),
    );
  }
}

class _SingleIconHero extends StatelessWidget {
  const _SingleIconHero({
    required this.icon,
    required this.accentColor,
    required this.pageIndex,
  });

  final IconData icon;
  final Color accentColor;
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        final clamped = value.clamp(0.0, 1.0);
        return Transform.scale(scale: 0.6 + (0.4 * clamped), child: child);
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: pageIndex == 1 ? 130.w : 110.w,
            height: pageIndex == 1 ? 130.w : 110.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.onPrimary.withValues(alpha: 0.12),
            ),
          ),
          Container(
            width: pageIndex == 1 ? 100.w : 84.w,
            height: pageIndex == 1 ? 100.w : 84.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accentColor.withValues(alpha: 0.25),
              border: Border.all(
                color: AppColors.onPrimary.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: Icon(icon, color: AppColors.onPrimary, size: 44.sp),
          ),
          if (pageIndex == 2)
            Positioned(
              top: 8.h,
              right: 28.w,
              child: Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryContainer,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.tertiaryContainer.withValues(alpha: 0.4),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.arrow_upward_rounded,
                  color: AppColors.onPrimary,
                  size: 16.sp,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FloatingIconBubble extends StatelessWidget {
  const _FloatingIconBubble({
    required this.icon,
    required this.size,
    required this.delay,
  });

  final IconData icon;
  final double size;
  final int delay;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + delay),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        final clamped = value.clamp(0.0, 1.0);
        return Transform.translate(
          offset: Offset(0, 8 * (1 - value)),
          child: Opacity(opacity: clamped, child: child),
        );
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.onPrimary.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppColors.onPrimary.withValues(alpha: 0.22)),
        ),
        child: Icon(
          icon,
          color: AppColors.onPrimary,
          size: size * 0.45,
        ),
      ),
    );
  }
}

class _StatChipsRow extends StatelessWidget {
  const _StatChipsRow({required this.chips});

  final List<String> chips;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8.w,
      runSpacing: 8.h,
      children: chips
          .map(
            (chip) => Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColors.onPrimary.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: AppColors.onPrimary.withValues(alpha: 0.25),
                ),
              ),
              child: Text(
                chip,
                style: TextStyle(
                  color: AppColors.onPrimary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
