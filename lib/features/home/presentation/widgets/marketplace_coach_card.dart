import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/app_card.dart';
import 'package:fitlink_user/features/home/domain/models/coach_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class MarketplaceCoachCard extends StatelessWidget {
  const MarketplaceCoachCard({
    super.key,
    required this.coach,
    this.isFavorite = false,
    this.onTap,
    this.onFavorite,
  });

  final CoachModel coach;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 24,
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Hero(
                coach: coach,
                isFavorite: isFavorite,
                onFavorite: onFavorite,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            coach.pitch,
                            style: Styles.coachHeadline,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.mintTint,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text.rich(
                            textDirection: TextDirection.ltr,
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '\$${coach.pricePerHour.toInt()}',
                                  style: Styles.coachPrice.copyWith(
                                    fontSize: 16.sp,
                                    height: 1.2,
                                  ),
                                ),
                                TextSpan(
                                  text: '/hr',
                                  style: Styles.coachPriceUnit.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            coach.name,
                            style: Styles.textWeight600.copyWith(fontSize: 15.sp),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (coach.isVerified) ...[
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.verified_rounded,
                            size: 16.sp,
                            color: AppColors.primary,
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      context.specializationJoined(coach.specialty),
                      style: Styles.labelSm,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: AppColors.tertiary,
                          size: 16.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          coach.rating.toStringAsFixed(1),
                          style: Styles.textWeight700.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.tertiary,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Flexible(
                          child: Text(
                            context.l10n.mccReviews(coach.reviewCount),
                            style: Styles.bodyMd.copyWith(fontSize: 14.sp),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Container(
                            width: 1,
                            height: 14.h,
                            color: AppColors.outlineVariant,
                          ),
                        ),
                        Icon(
                          coach.isOnline
                              ? Icons.videocam_rounded
                              : Icons.place_outlined,
                          size: 15.sp,
                          color: AppColors.onSurfaceVariant,
                        ),
                        SizedBox(width: 4.w),
                        Flexible(
                          child: Text(
                            coach.isOnline
                                ? context.l10n.bfOnlineAndInPerson
                                : context.l10n.bfInPerson,
                            style: Styles.labelSm,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: Semantics(
                            button: true,
                            label: context.l10n.mccViewProfileOf(coach.name),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: onTap,
                                borderRadius: BorderRadius.circular(12.r),
                                child: Ink(
                                  height: 48.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      context.l10n.mccViewProfile,
                                      style: Styles.labelLg,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Semantics(
                          button: true,
                          label: context.l10n.mccScheduleWith(coach.name),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: onTap,
                              borderRadius: BorderRadius.circular(12.r),
                              child: Ink(
                                width: 48.w,
                                height: 48.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: AppColors.primary,
                                    width: 1.5,
                                  ),
                                ),
                                child: Icon(
                                  Icons.calendar_month_rounded,
                                  color: AppColors.primary,
                                  size: 22.sp,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({
    required this.coach,
    required this.isFavorite,
    this.onFavorite,
  });

  final CoachModel coach;
  final bool isFavorite;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 148.h,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _InitialsBanner(name: coach.name),
          Positioned(
            top: 12.h,
            left: 12.w,
            child: Row(
              children: [
                if (coach.isVerified)
                  _StatusChip(
                    label: context.l10n.mccVerified,
                    icon: Icons.verified_rounded,
                  ),
                if (coach.isTopRated) ...[
                  SizedBox(width: 6.w),
                  _StatusChip(
                    label: context.l10n.mccTopRated,
                    icon: Icons.star_rounded,
                    isOrange: true,
                  ),
                ],
              ],
            ),
          ),
          Positioned(
            top: 12.h,
            right: 12.w,
            child: Semantics(
              button: true,
              label: isFavorite
                  ? context.l10n.mccRemoveSaved(coach.name)
                  : context.l10n.mccSave(coach.name),
              child: Material(
                color: AppColors.background.withValues(alpha: 0.8),
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: onFavorite,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 44.w,
                    height: 44.w,
                    child: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 20.sp,
                      color: isFavorite
                          ? AppColors.error
                          : AppColors.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InitialsBanner extends StatelessWidget {
  const _InitialsBanner({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final initials = _initialsFor(name);
    final hue = (name.hashCode.abs() % 40) + 120;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            HSLColor.fromAHSL(1, hue.toDouble(), 0.42, 0.28).toColor(),
            AppColors.primary.withValues(alpha: 0.85),
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              initials,
              style: TextStyle(
                fontSize: 36.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.onPrimary,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              name,
              style: Styles.labelSm.copyWith(color: AppColors.onPrimary),
            ),
          ],
        ),
      ),
    );
  }

  String _initialsFor(String name) {
    final parts = name
        .replaceAll(RegExp(r'^Coach\s+', caseSensitive: false), '')
        .trim()
        .split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.icon,
    this.isOrange = false,
  });

  final String label;
  final IconData icon;
  final bool isOrange;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isOrange ? AppColors.tertiary : AppColors.primary,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.sp, color: AppColors.onPrimary),
          SizedBox(width: 4.w),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.onPrimary,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}
