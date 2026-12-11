import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/coach_profile_model.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/verification_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/localization/labels.dart';

class CoachProfileSection extends StatelessWidget {
  const CoachProfileSection({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(title, style: Styles.sectionTitle.copyWith(fontSize: 20.sp)),
            ),
            if (trailing != null) trailing!,
          ],
        ),
        SizedBox(height: 12.h),
        child,
      ],
    );
  }
}

class CoachVerificationBadge extends StatelessWidget {
  const CoachVerificationBadge({super.key, required this.status});

  final VerificationStatus status;

  @override
  Widget build(BuildContext context) {
    final isVerified = status == VerificationStatus.verified;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isVerified
            ? AppColors.primaryContainer.withValues(alpha: 0.35)
            : AppColors.tertiaryContainer.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(
          color: isVerified
              ? AppColors.primary.withValues(alpha: 0.3)
              : AppColors.tertiary.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isVerified ? Icons.verified_rounded : Icons.hourglass_top_rounded,
            size: 14.sp,
            color: isVerified ? AppColors.primary : AppColors.tertiary,
          ),
          SizedBox(width: 6.w),
          Text(
            status.label(context.l10n),
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: isVerified ? AppColors.onPrimaryContainer : AppColors.onTertiaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class CoachSpecializationChips extends StatelessWidget {
  const CoachSpecializationChips({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: items.map((item) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(999.r),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
          ),
          child: Text(
            item,
            style: Styles.textWeight500.copyWith(
              fontSize: 13.sp,
              color: AppColors.onPrimaryContainer,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class CoachLanguageChips extends StatelessWidget {
  const CoachLanguageChips({super.key, required this.languages});

  final List<String> languages;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: languages.map((lang) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.translate_rounded, size: 14.sp, color: AppColors.outline),
              SizedBox(width: 6.w),
              Text(lang, style: Styles.bodyMd.copyWith(fontSize: 14.sp, color: AppColors.onSurface)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class CoachCertificationsList extends StatelessWidget {
  const CoachCertificationsList({super.key, required this.certifications});

  final List<CoachCertification> certifications;

  @override
  Widget build(BuildContext context) {
    if (certifications.isEmpty) {
      return _EmptySectionHint(
        icon: Icons.workspace_premium_outlined,
        message: context.l10n.cpwNoCerts,
      );
    }

    return Column(
      children: certifications.map((cert) {
        return Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(Icons.military_tech_rounded, color: AppColors.primary, size: 22.sp),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(cert.title, style: Styles.textWeight600.copyWith(fontSize: 15.sp)),
                      Text(
                        cert.year != null
              ? context.l10n.cpwCertLine(cert.issuer, cert.year!)
              : cert.issuer,
                        style: Styles.labelSm,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class CoachTransformationGallery extends StatelessWidget {
  const CoachTransformationGallery({super.key, required this.transformations});

  final List<CoachTransformation> transformations;

  @override
  Widget build(BuildContext context) {
    if (transformations.isEmpty) {
      return _EmptySectionHint(
        icon: Icons.photo_library_outlined,
        message: context.l10n.cpwGallerySoon,
      );
    }

    return SizedBox(
      height: 180.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: transformations.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final item = transformations[index];
          return Container(
            width: 260.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppColors.outlineVariant),
              color: AppColors.surfaceContainerLowest,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: _GalleryPlaceholder(label: context.l10n.cpwBefore)),
                      Container(width: 1, color: AppColors.outlineVariant),
                      Expanded(child: _GalleryPlaceholder(label: context.l10n.cpwAfter)),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Text(
                    item.caption,
                    style: Styles.labelSm.copyWith(color: AppColors.onSurface),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CoachAvailabilityGrid extends StatelessWidget {
  const CoachAvailabilityGrid({super.key, required this.slots});

  final List<CoachAvailabilitySlot> slots;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: slots.map((slot) {
        return Container(
          width: (1.sw - 32.w - 16.w) / 3,
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: slot.isAvailable
                ? AppColors.surfaceContainerLowest
                : AppColors.surfaceContainer.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: slot.isAvailable
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: Column(
            children: [
              Text(
                slot.day,
                style: Styles.textWeight600.copyWith(
                  fontSize: 13.sp,
                  color: slot.isAvailable ? AppColors.onSurface : AppColors.outline,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                slot.timeRange,
                style: Styles.labelSm.copyWith(
                  color: slot.isAvailable ? AppColors.primary : AppColors.outline,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class CoachMonthlyPriceCard extends StatelessWidget {
  const CoachMonthlyPriceCard({
    super.key,
    required this.monthlyPrice,
    required this.hourlyPrice,
  });

  final double monthlyPrice;
  final double hourlyPrice;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.12),
            AppColors.primaryContainer.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.cpwMonthlyPlan,
                  style: Styles.textWeight600.copyWith(fontSize: 15.sp),
                ),
                SizedBox(height: 4.h),
                Text(
                  context.l10n.cpwMonthlyPlanBody,
                  style: Styles.labelSm,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${monthlyPrice.toInt()} ${context.l10n.currencyEgp}',
                style: Styles.coachPrice.copyWith(fontSize: 28.sp),
              ),
              Text(
                context.l10n.cpMonthlyOrHourly(
                  '${hourlyPrice.toInt()} ${context.l10n.currencyEgp}',
                ),
                style: Styles.labelSm.copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CoachProfileStatsRow extends StatelessWidget {
  const CoachProfileStatsRow({
    super.key,
    required this.rating,
    required this.clientCount,
    required this.experienceYears,
    required this.reviewCount,
  });

  final double rating;
  final int clientCount;
  final int experienceYears;
  final int reviewCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          _StatCell(
            value: rating.toStringAsFixed(1),
            label: context.l10n.cpwReviews(reviewCount),
            icon: Icons.star_rounded,
            iconColor: AppColors.tertiaryContainer,
          ),
          _verticalDivider(),
          _StatCell(value: '$clientCount', label: context.l10n.chClients),
          _verticalDivider(),
          _StatCell(value: '$experienceYears+', label: context.l10n.cpwYears),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 36.h,
      color: AppColors.outlineVariant.withValues(alpha: 0.6),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.value,
    required this.label,
    this.icon,
    this.iconColor,
  });

  final String value;
  final String label;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: Styles.textWeight600.copyWith(
              fontSize: 18.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 12.sp, color: iconColor),
                SizedBox(width: 2.w),
              ],
              Text(label, style: Styles.labelSm),
            ],
          ),
        ],
      ),
    );
  }
}

class _GalleryPlaceholder extends StatelessWidget {
  const _GalleryPlaceholder({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceContainer,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image_outlined, size: 24.sp, color: AppColors.outline),
            SizedBox(height: 4.h),
            Text(label, style: Styles.labelSm),
          ],
        ),
      ),
    );
  }
}

class _EmptySectionHint extends StatelessWidget {
  const _EmptySectionHint({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.outline, size: 22.sp),
          SizedBox(width: 12.w),
          Expanded(child: Text(message, style: Styles.bodyMd.copyWith(fontSize: 14.sp))),
        ],
      ),
    );
  }
}
